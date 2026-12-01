import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart';

import '../models/playable_media.dart';
import '../models/video_settings.dart';
import '../models/webdav_item.dart';
import '../models/webdav_stream.dart';
import '../utils/l10n_host.dart';
import 'media_notification_channel.dart';

// The「音乐播放」channel definition lives in media_notification_channel.dart and
// is created at startup by NotificationPermissionService through
// flutter_local_notifications. Re-exported so existing importers (and tests) can
// keep reading the channel id from this file.
export 'media_notification_channel.dart' show kMediaNotificationChannelId;

/// Set true (or --dart-define=AUDIO_NOTIF_DEBUG=true) to log playbackState.
const bool kAudioNotifDebug = bool.fromEnvironment(
  'AUDIO_NOTIF_DEBUG',
  defaultValue: false,
);

void _notifLog(String message) {
  if (kAudioNotifDebug || kDebugMode) {
    developer.log(message, name: 'MusicAudioHandler');
  }
}

const _kAppChannel = MethodChannel('com.senkjm.media_manager/app');

/// Actions Android 13+ / lock screen / control center read from PlaybackState.
const Set<MediaAction> _kSystemActions = {
  MediaAction.play,
  MediaAction.pause,
  MediaAction.playPause,
  MediaAction.stop,
  MediaAction.seek,
  MediaAction.seekForward,
  MediaAction.seekBackward,
  MediaAction.skipToNext,
  MediaAction.skipToPrevious,
};

/// Media-control buttons reference app-bundled `drawable/ic_media_*` vectors
/// instead of the audio_service plugin's default `drawable/audio_service_*`
/// icons. On Android 13+ the stop control is turned into a CustomAction whose
/// builder throws "You must specify an icon resource id to build a
/// CustomAction" when the icon resolves to 0, and the plugin's own icons are
/// not reliably merged into this app's release build. App-owned vectors live
/// in the same source set as `ic_stat_music` (which already resolves as the
/// notification small icon), so these always resolve.
const MediaControl _kSkipPreviousControl = MediaControl(
  androidIcon: 'drawable/ic_media_skip_previous',
  label: 'Previous',
  action: MediaAction.skipToPrevious,
);
const MediaControl _kPlayControl = MediaControl(
  androidIcon: 'drawable/ic_media_play',
  label: 'Play',
  action: MediaAction.play,
);
const MediaControl _kPauseControl = MediaControl(
  androidIcon: 'drawable/ic_media_pause',
  label: 'Pause',
  action: MediaAction.pause,
);
const MediaControl _kStopControl = MediaControl(
  androidIcon: 'drawable/ic_media_stop',
  label: 'Stop',
  action: MediaAction.stop,
);
const MediaControl _kSkipNextControl = MediaControl(
  androidIcon: 'drawable/ic_media_skip_next',
  label: 'Next',
  action: MediaAction.skipToNext,
);

/// Which media the shared handler currently drives.
enum AudioHandlerMode {
  /// Local-cache music queue (default).
  music,

  /// Single streamed WebDAV video. Same MediaSession/notification, but only
  /// play/pause + seek controls and no queue.
  video,
}

/// audio_service handler owning the media_kit [Player]s. Pipes their playback
/// events into [playbackState] / [mediaItem] / [queue] so Android keeps an
/// active MediaSession + MediaStyle notification (system media center).
///
/// It drives **two** players: the music player (queue playback of cached
/// local files) and the video player (one streamed WebDAV URL). Only one is
/// active at a time — [mode] selects which; both publish through the same
/// notification so video playback also gets media controls.
///
/// CUE-sheet virtual tracks (clipStart/clipEnd) have no native clipping
/// source in media_kit, so this handler remaps raw player position/duration
/// to be clip-relative itself (seek offsets by clipStart, auto-advances at
/// clipEnd) to match the previous just_audio ClippingAudioSource behavior.
class MusicAudioHandler extends BaseAudioHandler with SeekHandler {
  MusicAudioHandler({Player? player, Player? videoPlayer})
    : _player = player ?? Player(),
      _videoPlayer = videoPlayer {
    _playingSub = _player.stream.playing.listen((_) {
      if (mode == AudioHandlerMode.music) _broadcastState();
    });
    _bufferingSub = _player.stream.buffering.listen((_) {
      if (mode == AudioHandlerMode.music) _broadcastState();
    });
    _positionSub = _player.stream.position.listen(_onPosition);
    _durationSub = _player.stream.duration.listen((raw) {
      if (mode != AudioHandlerMode.music) return;
      final dur = _clipDuration(raw);
      _durationController.add(dur);
      final current = mediaItem.valueOrNull;
      if (current != null) mediaItem.add(current.copyWith(duration: dur));
    });
    _completedSub = _player.stream.completed.listen((completed) {
      if (completed &&
          mode == AudioHandlerMode.music &&
          _index >= 0 &&
          !_gateEvents) {
        unawaited(skipToNext());
      }
    });
    _errorSub = _player.stream.error.listen((e) {
      _notifLog('media_kit error: $e');
    });
    // A pre-built video player (tests) still needs its stream plumbing, and
    // must never be recreated by the buffer-size path.
    if (_videoPlayer != null) {
      _videoPlayerInjected = true;
      _bindVideoStreams(_videoPlayer!);
    }
    // audio_service swallows setState/setMediaItem/setQueue platform-channel
    // failures (e.g. NO_SERVICE when the native AudioService binder is null)
    // into this stream instead of throwing — without listening, a broken
    // native bridge silently plays audio with no notification ever posted.
    _asyncErrorSub = AudioService.asyncError.listen((e) {
      _lastAsyncError = e.toString();
      _lastAsyncErrorAt = DateTime.now();
      _notifLog('AudioService.asyncError: $e');
    });
    unawaited(_ensureAudioSessionConfigured());
  }

  final Player _player;

  /// Created lazily on the first video stream so audio-only usage (and tests)
  /// never pay for a second libmpv instance.
  Player? _videoPlayer;

  /// Cache size (MB) the current [_videoPlayer] was constructed with, or null
  /// while it only came from the zero-arg getter / a test injection.
  int? _videoBufferSizeMb;

  /// libmpv `demuxer-readahead-secs` the current video player was built with.
  int? _videoReadAheadSeconds;

  /// libmpv `demuxer-lavf-buffersize` (KiB) the player was built with.
  int? _videoLavfBufferKb;

  /// True when the player was supplied to the constructor (tests): never
  /// recreate or dispose it.
  bool _videoPlayerInjected = false;

  StreamSubscription<bool>? _playingSub;
  StreamSubscription<bool>? _bufferingSub;
  StreamSubscription<bool>? _videoPlayingSub;
  StreamSubscription<bool>? _videoBufferingSub;
  StreamSubscription<Duration>? _videoPositionSub;
  StreamSubscription<Duration?>? _videoDurationSub;
  StreamSubscription<double>? _videoRateSub;
  StreamSubscription<String>? _videoErrorSub;

  AudioHandlerMode _mode = AudioHandlerMode.music;

  /// Which player the transport controls currently address.
  AudioHandlerMode get mode => _mode;
  bool get isVideoMode => _mode == AudioHandlerMode.video;

  /// The video player, creating it on first use.
  ///
  /// Owned by this handler (and therefore by `audio_service` on mobile) — the
  /// video screen only ever borrows it for a `VideoController`. Callers that
  /// know the configured cache size should use [videoPlayerForBuffer]; this
  /// getter only covers the "first ever use" case.
  Player get videoPlayer =>
      _videoPlayer ?? videoPlayerForBuffer(VideoBufferSettings.defaultMb);

  /// The video player, (re)created when [bufferSizeMb] differs from the cache
  /// size the current instance was built with.
  ///
  /// media_kit applies `PlayerConfiguration.bufferSize` as libmpv's
  /// `demuxer-max-bytes` / `demuxer-max-back-bytes` at construction time, so
  /// changing the setting means constructing a new Player. That only happens
  /// while starting a new video, never mid-playback.
  Player videoPlayerForBuffer(
    int bufferSizeMb, {
    int readAheadSeconds = VideoReadAheadSettings.defaultSeconds,
    int lavfBufferKb = VideoLavfBufferSettings.defaultKb,
  }) {
    final mb = VideoBufferSettings.clamp(bufferSizeMb);
    final readAhead = VideoReadAheadSettings.clampSeconds(readAheadSeconds);
    final lavfBuffer = VideoLavfBufferSettings.clampKb(lavfBufferKb);
    final existing = _videoPlayer;
    if (existing != null &&
        (_videoPlayerInjected ||
            (_videoBufferSizeMb == mb &&
                _videoReadAheadSeconds == readAhead &&
                _videoLavfBufferKb == lavfBuffer))) {
      return existing;
    }
    if (existing != null) {
      _notifLog(
        'video player config changed (cache ${mb}MB, readahead '
        '${readAhead}s, lavf buffer ${lavfBuffer}KiB); recreating',
      );
      _unbindVideoStreams();
      unawaited(existing.dispose());
    }
    final player = Player(
      configuration: PlayerConfiguration(
        bufferSize: VideoBufferSettings.bytesFor(mb),
        readAheadSeconds: readAhead,
        lavfBufferBytes: VideoLavfBufferSettings.bytesFor(lavfBuffer),
      ),
    );
    _notifLog(
      'video player created (cache ${mb}MB, readahead ${readAhead}s, '
      'lavf buffer ${lavfBuffer}KiB)',
    );
    _videoPlayer = player;
    _videoBufferSizeMb = mb;
    _videoReadAheadSeconds = readAhead;
    _videoLavfBufferKb = lavfBuffer;
    _bindVideoStreams(player);
    return player;
  }

  void _unbindVideoStreams() {
    unawaited(_videoPlayingSub?.cancel());
    unawaited(_videoBufferingSub?.cancel());
    unawaited(_videoPositionSub?.cancel());
    unawaited(_videoDurationSub?.cancel());
    unawaited(_videoRateSub?.cancel());
    unawaited(_videoErrorSub?.cancel());
    _videoPlayingSub = null;
    _videoBufferingSub = null;
    _videoPositionSub = null;
    _videoDurationSub = null;
    _videoRateSub = null;
    _videoErrorSub = null;
  }

  void _bindVideoStreams(Player p) {
    _videoPlayingSub = p.stream.playing.listen((_) {
      if (mode == AudioHandlerMode.video) _broadcastState();
    });
    _videoBufferingSub = p.stream.buffering.listen((_) {
      if (mode == AudioHandlerMode.video) _broadcastState();
    });
    _videoPositionSub = p.stream.position.listen(_onVideoPosition);
    _videoDurationSub = p.stream.duration.listen((raw) {
      if (mode != AudioHandlerMode.video) return;
      final dur = raw == Duration.zero ? null : raw;
      _durationController.add(dur);
      final current = mediaItem.valueOrNull;
      if (current != null) mediaItem.add(current.copyWith(duration: dur));
    });
    _videoRateSub = p.stream.rate.listen((_) {
      if (mode == AudioHandlerMode.video) _broadcastState();
    });
    _videoErrorSub = p.stream.error.listen((e) {
      _notifLog('video media_kit error: $e');
    });
  }

  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  StreamSubscription<bool>? _completedSub;
  StreamSubscription<String>? _errorSub;
  StreamSubscription<Object>? _asyncErrorSub;
  StreamSubscription<AudioInterruptionEvent>? _interruptionSub;
  StreamSubscription<void>? _becomingNoisySub;
  String? _lastAsyncError;
  DateTime? _lastAsyncErrorAt;

  /// Suppresses transient stream events while a source swap is in flight.
  bool _gateEvents = false;
  /// True while the media session is released because the video screen went to
  /// the background with background playback disabled.
  bool _videoSuspended = false;
  bool _duckedByInterruption = false;
  bool _pausedByInterruption = false;

  bool _audioSessionConfigured = false;

  final _positionController = StreamController<Duration>.broadcast();
  final _durationController = StreamController<Duration?>.broadcast();

  /// Optional resolver when skipping to a queue item that needs a local path.
  /// Resolve local file or stream URL for a queue row. Required for skip.
  Future<PlayableMedia?> Function(TrackInfo track)? resolvePlayable;

  /// Whether the open music source is a local file (cache) vs remote stream.
  /// Null when nothing is loaded.
  bool? _currentPlayableIsLocal;
  bool? get currentPlayableIsLocal => _currentPlayableIsLocal;

  final List<TrackInfo> _tracks = [];
  int _index = -1;

  List<TrackInfo> get tracks => List.unmodifiable(_tracks);
  int get index => _index;
  TrackInfo? get currentTrack =>
      (_index >= 0 && _index < _tracks.length) ? _tracks[_index] : null;

  /// Active player: video while streaming, otherwise the music queue player.
  Player get player =>
      _mode == AudioHandlerMode.video ? (_videoPlayer ?? _player) : _player;

  bool get playing => player.state.playing;

  /// Clip-relative position (0-based within clipStart..clipEnd); raw for video.
  Duration get position => _mode == AudioHandlerMode.video
      ? (_videoPlayer?.state.position ?? Duration.zero)
      : _clipRelative(_player.state.position);
  Stream<Duration> get positionStream => _positionController.stream;
  Stream<Duration?> get durationStream => _durationController.stream;

  Duration get _clipStartOf => currentTrack?.clipStart ?? Duration.zero;
  Duration? get _clipEndOf => currentTrack?.clipEnd;

  Duration _clipRelative(Duration raw) {
    final rel = raw - _clipStartOf;
    return rel.isNegative ? Duration.zero : rel;
  }

  Duration? _clipDuration(Duration? rawDuration) {
    final end = _clipEndOf;
    if (end != null) return end - _clipStartOf;
    if (rawDuration == null || rawDuration == Duration.zero) return null;
    final d = rawDuration - _clipStartOf;
    return d.isNegative ? Duration.zero : d;
  }

  void _onPosition(Duration raw) {
    if (_gateEvents || _mode != AudioHandlerMode.music) return;
    // Late position ticks from a stopped player must not republish state.
    if (_index < 0 && mediaItem.value == null) return;
    final rel = _clipRelative(raw);
    _positionController.add(rel);
    playbackState.add(playbackState.value.copyWith(updatePosition: rel));
    final end = _clipEndOf;
    if (end != null && raw >= end && _index >= 0) {
      unawaited(skipToNext());
    }
  }

  void _onVideoPosition(Duration raw) {
    if (_mode != AudioHandlerMode.video) return;
    _positionController.add(raw);
    playbackState.add(playbackState.value.copyWith(updatePosition: raw));
  }

  AudioSession? _audioSession;

  Future<void> _ensureAudioSessionConfigured() async {
    if (_audioSessionConfigured) return;
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());
      _interruptionSub = session.interruptionEventStream.listen(
        _onInterruption,
      );
      _becomingNoisySub = session.becomingNoisyEventStream.listen((_) {
        unawaited(pause());
      });
      _audioSession = session;
      _audioSessionConfigured = true;
      _notifLog('AudioSession configured (music) once');
    } catch (e) {
      _notifLog('AudioSession configure failed: $e');
    }
  }

  /// media_kit/libmpv has no automatic OS audio-focus handling like
  /// ExoPlayer, so interruptions (calls, other apps' media) must be applied
  /// manually via audio_session's recipe.
  ///
  /// Ignored while a video is streaming: the same session is active but the
  /// video must never be paused/ducked by the music-side recipe.
  void _onInterruption(AudioInterruptionEvent event) {
    if (_mode == AudioHandlerMode.video) return;
    if (event.begin) {
      switch (event.type) {
        case AudioInterruptionType.duck:
          _duckedByInterruption = true;
          unawaited(
            _player.setVolume((_player.state.volume * 0.5).clamp(0.0, 100.0)),
          );
          break;
        case AudioInterruptionType.pause:
        case AudioInterruptionType.unknown:
          if (_player.state.playing) {
            _pausedByInterruption = true;
            unawaited(pause());
          }
      }
    } else {
      switch (event.type) {
        case AudioInterruptionType.duck:
          if (_duckedByInterruption) {
            _duckedByInterruption = false;
            unawaited(_player.setVolume(100));
          }
          break;
        case AudioInterruptionType.pause:
          if (_pausedByInterruption) {
            _pausedByInterruption = false;
            unawaited(play());
          }
          break;
        case AudioInterruptionType.unknown:
          _pausedByInterruption = false;
      }
    }
  }

  /// Delegates to [mediaItemForTrack]; kept as a method for call sites that
  /// already hold the handler.
  MediaItem mediaItemFor(TrackInfo track) => mediaItemForTrack(track);

  /// mpv trims to [start]..[end] natively (via an on_load hook) — no
  /// separate play-then-seek blip like a manual seek-after-open would cause.
  Media _mediaFor(TrackInfo track, PlayableMedia playable) {
    return playable.toMedia(start: track.clipStart, end: track.clipEnd);
  }

  /// Replace queue and start playback at [startIndex] with a resolved playable.
  Future<void> loadAndPlay({
    required List<TrackInfo> playlist,
    required int startIndex,
    required PlayableMedia playable,
  }) async {
    if (playlist.isEmpty) return;
    final idx = startIndex.clamp(0, playlist.length - 1);
    _gateEvents = true;
    // Music reclaiming the session ends video bookkeeping first.
    if (_mode == AudioHandlerMode.video) {
      _mode = AudioHandlerMode.music;
      _videoSource = null;
    }
    _tracks
      ..clear()
      ..addAll(playlist);
    _index = idx;
    _currentPlayableIsLocal = playable.isLocal;
    if (playable.isLocal) {
      _tracks[_index].localPath = playable.localPath;
    }

    await _ensureAudioSessionConfigured();

    final items = _tracks.map(mediaItemFor).toList();
    queue.add(items);
    final item = items[_index];
    mediaItem.add(item);
    _notifLog('mediaItem set title=${item.title} artist=${item.artist}');

    playbackState.add(
      playbackState.value.copyWith(
        controls: _controls(playing: false),
        systemActions: _kSystemActions,
        androidCompactActionIndices: const [0, 1, 3],
        processingState: AudioProcessingState.buffering,
        playing: false,
        updatePosition: Duration.zero,
        bufferedPosition: Duration.zero,
        queueIndex: _index,
      ),
    );

    try {
      await _player.open(_mediaFor(_tracks[_index], playable), play: false);
      final dur = _clipDuration(_player.state.duration);
      _durationController.add(dur);
      mediaItem.add(item.copyWith(duration: dur ?? item.duration));
      await play();
    } finally {
      _gateEvents = false;
      _broadcastState();
    }
  }

  /// Restore a queue without opening/playing anything (cold-start restore).
  ///
  /// Publishes the queue/media item so the MiniPlayer and notification have the
  /// same entries the persisted playback queue holds. Playback starts only when
  /// the user taps play.
  void setQueue({required List<TrackInfo> tracks, required int index}) {
    _tracks
      ..clear()
      ..addAll(tracks);
    _index = tracks.isEmpty ? -1 : index.clamp(0, tracks.length - 1);
    queue.add(_tracks.map(mediaItemFor).toList());
    final current = currentTrack;
    mediaItem.add(current == null ? null : mediaItemFor(current));
    playbackState.add(
      playbackState.value.copyWith(
        processingState: AudioProcessingState.idle,
        playing: false,
        controls: _controls(playing: false),
        updatePosition: Duration.zero,
        queueIndex: _index >= 0 ? _index : null,
      ),
    );
  }

  /// Soft-replace the in-memory queue without stopping or seeking playback.
  ///
  /// [newIndex] must still point at the track currently playing. Used when
  /// auto-backfill adds same-folder siblings after scrape ingest.
  void replaceQueueKeepingPlayback({
    required List<TrackInfo> tracks,
    required int newIndex,
  }) {
    if (tracks.isEmpty) return;
    final idx = newIndex.clamp(0, tracks.length - 1);
    _tracks
      ..clear()
      ..addAll(tracks);
    _index = idx;
    final items = _tracks.map(mediaItemFor).toList();
    queue.add(items);
    final prev = mediaItem.valueOrNull;
    final item = items[_index];
    mediaItem.add(
      item.copyWith(duration: prev?.duration ?? item.duration),
    );
    if (!_gateEvents) {
      playbackState.add(
        playbackState.value.copyWith(
          queueIndex: _index,
        ),
      );
    }
  }

  /// Always expose skip + play/pause + stop so PlaybackState actions stay rich
  /// for Android 13+ system media buttons (not only notification addAction).
  List<MediaControl> _controls({required bool playing}) {
    return [
      _kSkipPreviousControl,
      if (playing) _kPauseControl else _kPlayControl,
      _kStopControl,
      _kSkipNextControl,
    ];
  }

  /// Video has no queue: play/pause + stop only, and no seek system actions.
  List<MediaControl> _videoControls({required bool playing}) {
    return [if (playing) _kPauseControl else _kPlayControl, _kStopControl];
  }

  static const Set<MediaAction> _kVideoSystemActions = {
    MediaAction.play,
    MediaAction.pause,
    MediaAction.playPause,
    MediaAction.stop,
    MediaAction.seek,
  };

  void _broadcastState() {
    if (_mode == AudioHandlerMode.video) {
      _broadcastVideoState();
      return;
    }
    if (_gateEvents) return;
    // Nothing loaded (e.g. late events from a player we just stopped) must not
    // republish an idle state: each idle publish restarts the media session and
    // re-posts the notification after it has been torn down.
    if (_index < 0 && mediaItem.value == null) return;
    final playingNow = _player.state.playing;
    final AudioProcessingState proc;
    if (_index < 0) {
      proc = AudioProcessingState.idle;
    } else if (_player.state.completed) {
      proc = AudioProcessingState.completed;
    } else if (_player.state.buffering) {
      proc = AudioProcessingState.buffering;
    } else {
      proc = AudioProcessingState.ready;
    }
    playbackState.add(
      playbackState.value.copyWith(
        controls: _controls(playing: playingNow),
        systemActions: _kSystemActions,
        androidCompactActionIndices: const [0, 1, 3],
        processingState: proc,
        playing: playingNow,
        updatePosition: position,
        bufferedPosition: _clipRelative(_player.state.buffer),
        speed: _player.state.rate,
        queueIndex: _index >= 0 ? _index : null,
      ),
    );
    _notifLog('playbackState playing=$playingNow proc=$proc idx=$_index');
  }

  void _broadcastVideoState() {
    if (_gateEvents) return;
    final vp = _videoPlayer;
    if (_videoSuspended || _videoSource == null || vp == null) return;
    final playingNow = vp.state.playing;
    final AudioProcessingState proc;
    if (vp.state.completed) {
      proc = AudioProcessingState.completed;
    } else if (vp.state.buffering) {
      proc = AudioProcessingState.buffering;
    } else {
      proc = AudioProcessingState.ready;
    }
    playbackState.add(
      playbackState.value.copyWith(
        controls: _videoControls(playing: playingNow),
        systemActions: _kVideoSystemActions,
        androidCompactActionIndices: const [0, 1],
        processingState: proc,
        playing: playingNow,
        updatePosition: vp.state.position,
        bufferedPosition: vp.state.buffer,
        speed: vp.state.rate,
        queueIndex: null,
      ),
    );
    _notifLog('video playbackState playing=$playingNow proc=$proc');
  }

  // --- Video mode -------------------------------------------------------

  WebDavStreamSource? _videoSource;

  /// Currently streamed video (null outside video mode).
  WebDavStreamSource? get videoSource => _videoSource;

  /// Take over the MediaSession / notification for a single streamed video.
  ///
  /// Publishes the video as the current [mediaItem] with a play/pause-only
  /// control set. The paused music queue (`_tracks` / `_index`) is **kept**, so
  /// leaving the video restores the music session exactly where it was paused.
  /// Must be paired with [exitVideoMode]. When [autoplay] is true the media is
  /// opened playing (a plain media_kit player does this; opening paused and
  /// calling `play()` afterwards left libmpv's audio device in a worse state
  /// after seeks).
  /// Media item published for a video stream (used on entry and resume).
  MediaItem _videoItemFor(WebDavStreamSource source) {
    final isMusic = source.kind == StreamKind.music;
    return MediaItem(
      id: '${isMusic ? 'stream' : 'video'}|${source.accountId}|${source.remotePath}',
      title: source.name,
      album: isMusic
          ? L10nHost.current.streamPlayback
          : L10nHost.current.netVideo,
      artist: L10nHost.current.mediaArtistWebdav,
      extras: {
        'kind': isMusic ? 'stream_music' : 'video',
        'accountId': source.accountId,
        'remotePath': source.remotePath,
      },
    );
  }

  Future<void> enterVideoMode(
    WebDavStreamSource source, {
    Media? media,
    bool autoplay = false,
  }) async {
    _gateEvents = true;
    try {
      _mode = AudioHandlerMode.video;
      _videoSource = source;
      await _ensureAudioSessionConfigured();

      final item = _videoItemFor(source);
      mediaItem.add(item);
      // A queue-less session keeps the notification but hides skip controls.
      queue.add(const []);

      playbackState.add(
        playbackState.value.copyWith(
          controls: _videoControls(playing: false),
          systemActions: _kVideoSystemActions,
          androidCompactActionIndices: const [0, 1],
          processingState: AudioProcessingState.buffering,
          playing: false,
          updatePosition: Duration.zero,
          bufferedPosition: Duration.zero,
          queueIndex: null,
        ),
      );
      if (media != null) {
        await videoPlayer.open(media, play: autoplay);
        final dur = videoPlayer.state.duration;
        mediaItem.add(
          item.copyWith(duration: dur == Duration.zero ? null : dur),
        );
      }
    } finally {
      _gateEvents = false;
      _broadcastVideoState();
    }
  }

  /// Point the stream session at another track without touching the player
  /// playlist. Artwork is cleared; the screen sets it when a picture exists.
  void retargetStream(WebDavStreamSource source) {
    if (_mode != AudioHandlerMode.video) return;
    _videoSource = source;
    mediaItem.add(_videoItemFor(source));
  }

  /// Release the system media session while the video screen is in the
  /// background and background playback is disabled.
  ///
  /// The player (and its position) stay alive; only the MediaItem/PlaybackState
  /// are retracted so Android tears down the media notification instead of
  /// leaving paused video controls in the notification panel.
  Future<void> suspendVideoSession() async {
    if (_mode != AudioHandlerMode.video) return;
    if (_videoSuspended) return;
    final vp = _videoPlayer;
    if (vp == null) return;
    if (vp.state.playing) {
      try {
        await vp.pause();
      } catch (_) {}
    }
    _videoSuspended = true;
    mediaItem.add(null);
    queue.add(const []);
    playbackState.add(
      playbackState.value.copyWith(
        controls: const [],
        systemActions: const {},
        processingState: AudioProcessingState.idle,
        playing: false,
        updatePosition: vp.state.position,
      ),
    );
    try {
      await _audioSession?.setActive(false);
    } catch (_) {}
    _notifLog('suspendVideoSession');
  }

  /// Republish the video session after [suspendVideoSession].
  Future<void> resumeVideoSession() async {
    if (_mode != AudioHandlerMode.video || !_videoSuspended) return;
    final source = _videoSource;
    if (source == null) return;
    _videoSuspended = false;
    await _ensureAudioSessionConfigured();
    try {
      await _audioSession?.setActive(true);
    } catch (_) {}
    final vp = _videoPlayer;
    final item = _videoItemFor(source);
    mediaItem.add(
      vp == null || vp.state.duration == Duration.zero
          ? item
          : item.copyWith(duration: vp.state.duration),
    );
    queue.add(const []);
    _broadcastVideoState();
    _notifLog('resumeVideoSession');
  }

  /// Local or content URI the existing notification path can load.
  void setStreamArtUri(Uri? artUri) {
    final current = mediaItem.value;
    if (current == null || _videoSource == null) return;
    mediaItem.add(current.copyWith(artUri: artUri));
  }

  /// Update stream MediaItem title / artist / album / duration in place.
  ///
  /// Ignores the update when [remotePath] no longer matches the active stream
  /// (a neighbor prefetch must not overwrite the current notification).
  void setStreamTags({
    required String remotePath,
    String? title,
    String? artist,
    String? album,
    Duration? duration,
  }) {
    if (_mode != AudioHandlerMode.video) return;
    final source = _videoSource;
    final current = mediaItem.value;
    if (source == null || current == null) return;
    if (source.remotePath != remotePath) return;
    mediaItem.add(
      current.copyWith(
        title: (title != null && title.trim().isNotEmpty)
            ? title.trim()
            : current.title,
        artist: (artist != null && artist.trim().isNotEmpty)
            ? artist.trim()
            : current.artist,
        album: (album != null && album.trim().isNotEmpty)
            ? album.trim()
            : current.album,
        duration: duration ?? current.duration,
      ),
    );
  }

  /// Leave video mode and release the media session.
  ///
  /// Stopping must **not** restore a paused music MediaItem: a paused item
  /// keeps the media notification (and its controls) alive after the user has
  /// stopped playback, which reads as a leaked notification. The music queue is
  /// released here too; resuming music is an explicit in-app action.
  Future<void> exitVideoMode() async {
    if (_mode != AudioHandlerMode.video && _videoSource == null) return;
    _gateEvents = true;
    try {
      try {
        await _videoPlayer?.stop();
      } catch (_) {}
      try {
        await _player.stop();
      } catch (_) {}
      _mode = AudioHandlerMode.music;
      _videoSource = null;
      _tracks.clear();
      _index = -1;
      _currentPlayableIsLocal = null;
      mediaItem.add(null);
      queue.add(const []);
      _durationController.add(null);
      playbackState.add(
        playbackState.value.copyWith(
          controls: _controls(playing: false),
          systemActions: _kSystemActions,
          androidCompactActionIndices: const [0, 1, 3],
          processingState: AudioProcessingState.idle,
          playing: false,
          updatePosition: Duration.zero,
          queueIndex: null,
        ),
      );
      unawaited(_audioSession?.setActive(false));
    } finally {
      _gateEvents = false;
    }
    _notifLog('exitVideoMode (released)');
  }

  /// Stop any in-flight music session without touching the video player.
  /// Used to enforce "video playback pauses music".
  Future<void> pauseMusicForVideo() async {
    try {
      if (_player.state.playing) await _player.pause();
    } catch (_) {}
  }

  Future<void> _loadIndex(int idx) async {
    if (idx < 0 || idx >= _tracks.length) return;
    _gateEvents = true;
    _index = idx;
    if (_mode == AudioHandlerMode.video) {
      _mode = AudioHandlerMode.music;
      _videoSource = null;
    }
    final track = _tracks[_index];
    PlayableMedia? playable;
    final existing = track.localPath;
    if (existing != null && File(existing).existsSync()) {
      playable = PlayableMedia.file(existing);
    } else {
      final resolver = resolvePlayable;
      if (resolver != null) {
        playable = await resolver(track);
        if (playable != null && playable.isLocal) {
          track.localPath = playable.localPath;
        }
      }
    }
    if (playable == null) {
      _gateEvents = false;
      throw StateError(L10nHost.current.svcLocalFileUnavailable);
    }
    _currentPlayableIsLocal = playable.isLocal;
    final item = mediaItemFor(track);
    mediaItem.add(item);
    queue.add(_tracks.map(mediaItemFor).toList());
    playbackState.add(
      playbackState.value.copyWith(
        processingState: AudioProcessingState.buffering,
        playing: false,
        controls: _controls(playing: false),
        systemActions: _kSystemActions,
        androidCompactActionIndices: const [0, 1, 3],
        queueIndex: _index,
      ),
    );
    try {
      await _player.open(_mediaFor(track, playable), play: false);
      final dur = _clipDuration(_player.state.duration);
      _durationController.add(dur);
      mediaItem.add(item.copyWith(duration: dur ?? item.duration));
      await play();
    } finally {
      _gateEvents = false;
      _broadcastState();
    }
  }

  @override
  Future<void> play() async {
    if (_mode == AudioHandlerMode.video) {
      playbackState.add(
        playbackState.value.copyWith(
          playing: true,
          controls: _videoControls(playing: true),
          systemActions: _kVideoSystemActions,
          androidCompactActionIndices: const [0, 1],
          processingState:
              playbackState.value.processingState == AudioProcessingState.idle
              ? AudioProcessingState.buffering
              : playbackState.value.processingState,
          updatePosition: videoPlayer.state.position,
        ),
      );
      unawaited(_audioSession?.setActive(true));
      await videoPlayer.play();
      return;
    }
    playbackState.add(
      playbackState.value.copyWith(
        playing: true,
        processingState:
            playbackState.value.processingState == AudioProcessingState.idle
            ? AudioProcessingState.buffering
            : playbackState.value.processingState,
        controls: _controls(playing: true),
        systemActions: _kSystemActions,
        androidCompactActionIndices: const [0, 1, 3],
        updatePosition: position,
        queueIndex: _index >= 0 ? _index : null,
      ),
    );
    _notifLog('play() -> playing=true');
    unawaited(_audioSession?.setActive(true));
    await _player.play();
  }

  @override
  Future<void> pause() async {
    if (_mode == AudioHandlerMode.video) {
      playbackState.add(
        playbackState.value.copyWith(
          playing: false,
          controls: _videoControls(playing: false),
          systemActions: _kVideoSystemActions,
          androidCompactActionIndices: const [0, 1],
          updatePosition: videoPlayer.state.position,
        ),
      );
      await videoPlayer.pause();
      return;
    }
    playbackState.add(
      playbackState.value.copyWith(
        playing: false,
        controls: _controls(playing: false),
        systemActions: _kSystemActions,
        androidCompactActionIndices: const [0, 1, 3],
        updatePosition: position,
      ),
    );
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    // Video owns its own teardown (VideoPlaybackService calls exitVideoMode),
    // so a stop while streaming must not touch the music queue.
    if (_mode == AudioHandlerMode.video) {
      await exitVideoMode();
      return;
    }
    // Stay gated through the native reset so its own stream events (which
    // fire synchronously against the stale, about-to-be-cleared queue/index)
    // don't race our explicit idle broadcast below. The next loadAndPlay/
    // _loadIndex re-gates anyway.
    _gateEvents = true;
    try {
      await _player.stop();
      await super.stop();
      unawaited(_audioSession?.setActive(false));
    } finally {
      mediaItem.add(null);
      queue.add(const []);
      _index = -1;
      _tracks.clear();
      _currentPlayableIsLocal = null;
      _durationController.add(null);
      playbackState.add(
        playbackState.value.copyWith(
          processingState: AudioProcessingState.idle,
          playing: false,
          updatePosition: Duration.zero,
          queueIndex: null,
        ),
      );
    }
  }

  /// Do not stop when the Activity task is removed while media FGS runs.
  /// Explicit stop only via pause/stop controls or drawer 「退出应用」.
  @override
  Future<void> onTaskRemoved() async {}

  @override
  Future<void> seek(Duration position) {
    if (_mode == AudioHandlerMode.video) {
      return videoPlayer.seek(position);
    }
    return _player.seek(_clipStartOf + position);
  }

  @override
  Future<void> skipToNext() async {
    if (_mode == AudioHandlerMode.video) return;
    if (_index + 1 >= _tracks.length) {
      // Keep session metadata; just pause at end rather than idle/NONE.
      await pause();
      await seek(Duration.zero);
      return;
    }
    await _loadIndex(_index + 1);
  }

  @override
  Future<void> skipToPrevious() async {
    if (_mode == AudioHandlerMode.video) return;
    if (position > const Duration(seconds: 3)) {
      await seek(Duration.zero);
      return;
    }
    if (_index <= 0) {
      await seek(Duration.zero);
      return;
    }
    await _loadIndex(_index - 1);
  }

  @override
  Future<void> skipToQueueItem(int index) {
    if (_mode == AudioHandlerMode.video) return Future<void>.value();
    return _loadIndex(index);
  }

  /// Native probe: session / posted notification / channel importance.
  Future<String> probeMediaNotificationNative() async {
    if (kIsWeb || !Platform.isAndroid) {
      return '仅 Android 可探测媒体通知';
    }
    try {
      final raw = await _kAppChannel.invokeMethod<dynamic>(
        'mediaNotificationDiagnostics',
      );
      if (raw is Map) {
        final map = raw.map((k, v) => MapEntry(k.toString(), v));
        final svc = map['audioServiceRunning'] == true;
        final active = map['mediaSessionActive'] == true;
        final posted = map['notificationPosted'] == true;
        final perm = map['notificationsEnabled'];
        final chImp = map['channelImportance'];
        final chName = map['channelId'];
        final ourSessions = map['ourActiveSessionCount'];
        final channelExists = map['channelExists'] == true;
        final channelBlocked = map['channelBlocked'] == true;
        final mfr = map['manufacturer']?.toString() ?? '';
        final model = map['model']?.toString() ?? '';
        final sdk = map['sdk'];
        final hint = (!posted || channelBlocked)
            ? L10nHost.current.ntfProbeHint(
                L10nHost.current.ntfMediaChannelName,
              )
            : '';
        return L10nHost.current.ntfProbeReport(
          svc
              ? L10nHost.current.ntfProbeRunning
              : L10nHost.current.ntfProbeNone,
          active
              ? L10nHost.current.ntfProbeActive
              : L10nHost.current.ntfProbeInactive,
          posted
              ? L10nHost.current.ntfProbePosted
              : L10nHost.current.ntfProbeNotPosted,
          '$perm',
          '$chName',
          '${channelExists ? "" : L10nHost.current.ntfProbeChanMissing}'
              '${channelBlocked ? L10nHost.current.ntfProbeChanBlocked : ""}',
          '$chImp',
          '$ourSessions',
          '$mfr $model sdk=$sdk',
          hint,
        );
      }
      return L10nHost.current.ntfProbeReturn('$raw');
    } on MissingPluginException {
      return L10nHost.current.ntfProbeChannelUnavailable;
    } on PlatformException catch (e) {
      return L10nHost.current.ntfProbeFailed('${e.message}');
    }
  }

  /// Debug helper: force a MediaItem + playing state so Settings can verify
  /// that a MediaStyle notification appears without a full library download.
  Future<String> debugForceMediaNotification({String? localPath}) async {
    await _ensureAudioSessionConfigured();
    TrackInfo? track = currentTrack;
    String? path = localPath ?? track?.localPath;
    if (path == null || !File(path).existsSync()) {
      // Prefer any queued track with a readable file.
      for (final t in _tracks) {
        final p = t.localPath;
        if (p != null && File(p).existsSync()) {
          track = t;
          path = p;
          break;
        }
      }
    }
    if (track == null || path == null || !File(path).existsSync()) {
      final probe = await probeMediaNotificationNative();
      return L10nHost.current.ntfForceNoAudio(probe, _asyncErrorSuffix);
    }
    final idx = _tracks.indexWhere(
      (t) =>
          t.remotePath == track!.remotePath && t.accountId == track.accountId,
    );
    await loadAndPlay(
      playlist: idx >= 0 ? _tracks : [track],
      startIndex: idx >= 0 ? idx : 0,
      playable: PlayableMedia.file(path),
    );
    // Give the platform a beat to post FGS notification.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final st = playbackState.value;
    final probe = await probeMediaNotificationNative();
    return L10nHost.current.ntfForcePlayed(
      track.displayTitle,
      'playing=${st.playing} proc=${st.processingState}',
      probe,
      _asyncErrorSuffix,
    );
  }

  /// Reports the last error audio_service swallowed from a platform-channel
  /// call (e.g. "NO_SERVICE" — native AudioService binder is null), if recent.
  String get _asyncErrorSuffix {
    final err = _lastAsyncError;
    final at = _lastAsyncErrorAt;
    if (err == null || at == null) return '';
    if (DateTime.now().difference(at) > const Duration(minutes: 2)) return '';
    return L10nHost.current.ntfAsyncError(err);
  }

  Future<void>? _disposeFuture;

  Future<void> disposePlayer() {
    return _disposeFuture ??= _disposePlayerImpl();
  }

  Future<void> _disposePlayerImpl() async {
    try {
      await _videoPlayer?.stop();
    } catch (_) {}
    try {
      await _player.stop();
    } catch (_) {}

    await _playingSub?.cancel();
    await _bufferingSub?.cancel();
    await _positionSub?.cancel();
    await _durationSub?.cancel();
    await _completedSub?.cancel();
    await _errorSub?.cancel();
    await _videoPlayingSub?.cancel();
    await _videoBufferingSub?.cancel();
    await _videoPositionSub?.cancel();
    await _videoDurationSub?.cancel();
    await _videoRateSub?.cancel();
    await _videoErrorSub?.cancel();
    await _asyncErrorSub?.cancel();
    await _interruptionSub?.cancel();
    await _becomingNoisySub?.cancel();
    await _positionController.close();
    await _durationController.close();
    await _player.dispose();
    await _videoPlayer?.dispose();
    _videoPlayer = null;
  }
}

/// Creates and registers the platform audio service (Android/iOS).
/// Must be called before any other media_kit [Player] is created.
Future<MusicAudioHandler> initMusicAudioService() {
  return AudioService.init<MusicAudioHandler>(
    builder: MusicAudioHandler.new,
    config: AudioServiceConfig(
      // v4: fresh channel so IMPORTANCE_DEFAULT + lockscreen visibility apply
      // (Android never upgrades an existing channel in-place; ColorOS may
      // have silenced v3). The channel itself is created by
      // NotificationPermissionService via flutter_local_notifications; these
      // values must mirror `kMediaNotificationChannel`.
      androidNotificationChannelId: kMediaNotificationChannelId,
      androidNotificationChannelName: kMediaNotificationChannelName,
      androidNotificationChannelDescription:
          kMediaNotificationChannelDescription,
      // MUST stay false while androidStopForegroundOnPause is false:
      // audio_service asserts `!androidNotificationOngoing ||
      // androidStopForegroundOnPause` in its constructor, and that assertion is
      // evaluated in main() *before* runApp — throwing it leaves a permanently
      // blank Flutter surface with no visible error (no crash dialog, just a
      // black screen; only logcat shows the unhandled exception).
      //
      // "Ongoing" only means the notification cannot be dismissed by the user;
      // keeping the FGS alive across pause is what
      // androidStopForegroundOnPause: false already does, so nothing is lost.
      androidNotificationOngoing: false,
      // Keep FGS while paused so Android 12+ does not block restarting
      // startForegroundService when play() races with event-driven pause.
      androidStopForegroundOnPause: false,
      androidNotificationIcon: kMediaNotificationIcon,
      androidNotificationClickStartsActivity: true,
      androidShowNotificationBadge: false,
    ),
  );
}

/// Pure [TrackInfo] → [MediaItem] mapping for the media session.
///
/// Top-level on purpose: the identity / title / art rules are worth testing
/// without spinning up a native mpv player, which is what made these assertions
/// unrunnable off-device.
///
/// The id is **网盘名 + remotePath** — the app's binding key — rather than the
/// resolved account id: playlists and some library rows carry no account id at
/// all, so keying on it produced `|/path` ids that collided across disks and
/// left `extras` empty.
MediaItem mediaItemForTrack(TrackInfo track) {
  // Title is required for the system media center; never leave it empty.
  final title = track.displayTitle.trim().isEmpty
      ? track.fileName
      : track.displayTitle;
  final clipEnd = track.clipEnd;
  final duration = clipEnd != null
      ? clipEnd - (track.clipStart ?? Duration.zero)
      : track.duration;
  final cover = track.coverPath;
  final artUri = (cover == null || cover.isEmpty || !File(cover).existsSync())
      ? null
      : Uri.file(cover);
  return MediaItem(
    id: '${track.sourceName}|${track.remotePath}',
    title: title,
    album: track.album,
    artist: track.displayArtistFor(L10nHost.current),
    duration: duration,
    artUri: artUri,
    extras: {
      'sourceName': track.sourceName,
      'remotePath': track.remotePath,
      'fileName': track.fileName,
      'localPath': track.localPath,
    },
  );
}
