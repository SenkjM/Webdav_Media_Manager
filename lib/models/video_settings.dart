import '../l10n/generated/app_localizations.dart';

/// Video streaming cache size, in megabytes.
///
/// media_kit turns this into libmpv's `demuxer-max-bytes` /
/// `demuxer-max-back-bytes`, and it can only be applied when the [Player] is
/// constructed — so the value is the *Player*'s buffer size, not a per-media
/// property.
abstract final class VideoBufferSettings {
  static const int minMb = 8;
  static const int maxMb = 512;
  static const int defaultMb = 64;

  /// Preset chips next to the slider.
  static const List<int> presets = [32, 64, 128, 256];

  /// Bytes handed to `PlayerConfiguration.bufferSize`.
  static int bytesFor(int mb) => clamp(mb) * 1024 * 1024;

  static int clamp(int mb) {
    if (mb < minMb) return minMb;
    if (mb > maxMb) return maxMb;
    return mb;
  }
}

/// Prefetch policy around a seek target.
///
/// This used to be user-configurable in seconds; the proxy byte-range cache
/// now owns the memory budget, so the prefetch is a fixed internal policy:
/// warm ~5 s of video into the cache before libmpv asks for it.
abstract final class SeekPrewarmPolicy {
  /// Fixed prefetch window (seconds of video).
  static const int seconds = 5;

  /// Used when the file's average bitrate is unknown (size or duration absent).
  static const int fallbackBytes = 4 * 1024 * 1024;

  /// Rarely useful to fetch more than this for one gesture.
  static const int maxBytes = 64 * 1024 * 1024;

  /// Lower bound when the bitrate is known but very low (e.g. audio-heavy).
  static const int minBytes = 1 * 1024 * 1024;

  /// Skip the prefetch when this much data is already buffered past the target.
  static const int skipAheadBytes = 16 * 1024 * 1024;

  /// Prefetch size for [seconds] of playback, from the file's average bitrate.
  ///
  /// Returns 0 when [seconds] is 0; falls back to [fallbackBytes] when the
  /// bitrate is unknown, and clamps to [minBytes]..[maxBytes] otherwise.
  static int bytesFor({
    required int size,
    required Duration? duration,
    required int seconds,
  }) {
    if (seconds <= 0) return 0;
    final durationMs = duration?.inMilliseconds ?? 0;
    if (size <= 0 || durationMs <= 0) return fallbackBytes;
    final bytesPerSecond = size / (durationMs / 1000.0);
    final bytes = (bytesPerSecond * seconds).round();
    if (bytes < minBytes) return minBytes;
    if (bytes > maxBytes) return maxBytes;
    return bytes;
  }
}

/// Seconds of video libmpv keeps buffered ahead of playback.
///
/// media_kit's vendored [PlayerConfiguration.readAheadSeconds] maps this to
/// mpv's demuxer-readahead-secs; [VideoBufferSettings] caps the bytes, so
/// both are applied when the Player is constructed.
abstract final class VideoReadAheadSettings {
  static const int minSeconds = 1;
  static const int maxSeconds = 60;
  static const int defaultSeconds = 5;

  /// Preset chips next to the slider.
  static const List<int> presets = [1, 5, 10, 30];

  static int clampSeconds(int seconds) {
    if (seconds < minSeconds) return minSeconds;
    if (seconds > maxSeconds) return maxSeconds;
    return seconds;
  }
}

/// Size of libavformat's stream read buffer (`--demuxer-lavf-buffersize`).
///
/// This is how many bytes each HTTP range request asks for. libmpv's default
/// is 32 KiB, which is dominated by round-trip latency on a remote mount;
/// raising it amortises the RTT at the cost of extra prefetch traffic.
///
/// media_kit's vendored [PlayerConfiguration.lavfBufferBytes] maps this to
/// mpv, so the value is applied when the Player is constructed.
abstract final class VideoLavfBufferSettings {
  /// libmpv's own default, in KiB (`--demuxer-lavf-buffersize=32768`).
  static const int minKb = 32;

  /// Upper bound offered by the UI (10 MiB).
  static const int maxKb = 10 * 1024;
  static const int defaultKb = 32;

  /// Preset chips next to the slider.
  static const List<int> presets = [32, 256, 1024, 4096, 10240];

  /// Bytes handed to `PlayerConfiguration.lavfBufferBytes`.
  static int bytesFor(int kb) => clampKb(kb) * 1024;

  static int clampKb(int kb) {
    if (kb < minKb) return minKb;
    if (kb > maxKb) return maxKb;
    return kb;
  }
}

/// Actions bindable to a video-player gesture (left/right double-tap or
/// long-press). Values are persisted by their [storageKey].
enum VideoGestureAction {
  none,
  back10s,
  forward10s,
  back30s,
  forward30s,
  toggleRate2x,
  playPause,
}

extension VideoGestureActionX on VideoGestureAction {
  String get storageKey => switch (this) {
    VideoGestureAction.none => 'none',
    VideoGestureAction.back10s => 'back10s',
    VideoGestureAction.forward10s => 'forward10s',
    VideoGestureAction.back30s => 'back30s',
    VideoGestureAction.forward30s => 'forward30s',
    VideoGestureAction.toggleRate2x => 'toggle2x',
    VideoGestureAction.playPause => 'play_pause',
  };

  String label(AppLocalizations l10n) => switch (this) {
    VideoGestureAction.none => l10n.videoGestureNone,
    VideoGestureAction.back10s => l10n.videoGestureBack10s,
    VideoGestureAction.forward10s => l10n.videoGestureForward10s,
    VideoGestureAction.back30s => l10n.videoGestureBack30s,
    VideoGestureAction.forward30s => l10n.videoGestureForward30s,
    // Long-press only: hold to speed up, release to restore.
    VideoGestureAction.toggleRate2x => l10n.videoGestureHoldSpeedUp,
    VideoGestureAction.playPause => l10n.videoGesturePlayPause,
  };

  static VideoGestureAction fromStorageKey(String? key) {
    switch (key) {
      case 'back10s':
        return VideoGestureAction.back10s;
      case 'forward10s':
        return VideoGestureAction.forward10s;
      case 'back30s':
        return VideoGestureAction.back30s;
      case 'forward30s':
        return VideoGestureAction.forward30s;
      case 'toggle2x':
        return VideoGestureAction.toggleRate2x;
      case 'play_pause':
        return VideoGestureAction.playPause;
      case 'none':
      default:
        return VideoGestureAction.none;
    }
  }
}

/// Whether subtitles are drawn.
///
/// There is deliberately no "inside the picture" mode any more: the player's
/// control bars hug the picture's edges, so the only predictable place that
/// never fights with them is **just above the bottom control bar** (and at the
/// bottom of the window when the controls are hidden). Size is configurable in
/// 视频播放设置.
enum VideoSubtitlePosition {
  /// Drawn above the bottom control bar (or at the window bottom when hidden).
  visible,

  /// Hidden entirely.
  hidden,
}

extension VideoSubtitlePositionX on VideoSubtitlePosition {
  String get storageKey => switch (this) {
    VideoSubtitlePosition.visible => 'visible',
    VideoSubtitlePosition.hidden => 'hidden',
  };

  String label(AppLocalizations l10n) => switch (this) {
    VideoSubtitlePosition.visible => l10n.videoSubtitleVisible,
    VideoSubtitlePosition.hidden => l10n.videoSubtitleHidden,
  };

  static VideoSubtitlePosition fromStorageKey(String? key) => key == 'hidden'
      ? VideoSubtitlePosition.hidden
      : VideoSubtitlePosition.visible;
}

/// Default primary (tap) action for a video file in the network library.
enum VideoTapAction {
  /// Stream the video from WebDAV and open the player.
  open,

  /// Enqueue the file for download instead of playing.
  download,
}

extension VideoTapActionX on VideoTapAction {
  String get storageKey => switch (this) {
    VideoTapAction.open => 'open',
    VideoTapAction.download => 'download',
  };

  String label(AppLocalizations l10n) => switch (this) {
    VideoTapAction.open => l10n.videoTapOpen,
    VideoTapAction.download => l10n.videoTapDownload,
  };

  static VideoTapAction fromStorageKey(String? key) =>
      key == 'download' ? VideoTapAction.download : VideoTapAction.open;
}

/// Default primary (tap) action for a music file in the network library.
enum MusicTapAction {
  /// Enqueue the file for download.
  download,

  /// Play from cache when available; otherwise fall back to download.
  play,
}

extension MusicTapActionX on MusicTapAction {
  String get storageKey => switch (this) {
    MusicTapAction.download => 'download',
    MusicTapAction.play => 'play',
  };

  String label(AppLocalizations l10n) => switch (this) {
    MusicTapAction.download => l10n.musicTapDownload,
    MusicTapAction.play => l10n.musicTapPlayCached,
  };

  static MusicTapAction fromStorageKey(String? key) =>
      key == 'play' ? MusicTapAction.play : MusicTapAction.download;
}
