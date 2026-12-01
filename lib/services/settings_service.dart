import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/directory_walk.dart';
import '../models/cache_policy.dart';
import '../models/manga_read_mode.dart';
import '../models/app_locale.dart';
import '../models/app_theme_mode.dart';
import '../models/file_actions.dart';
import '../models/file_type_config.dart';
import '../models/library_track.dart';
import '../models/folder_view_mode.dart';
import '../models/music_library_backfill_root.dart';
import '../models/music_stream.dart';
import '../models/snack_duration.dart';
import '../models/sync_interval.dart';
import '../models/proxy_cache_settings.dart';
import '../models/video_settings.dart';
import '../utils/cover_image.dart';
import '../utils/subtitle_sidecar.dart';

import 'rust_core_service.dart';
import 'transcode_preset_catalog.dart';
import '../models/page_turn_direction.dart';
import '../models/manga_build.dart';

/// App preferences (cache retention, library sort, backup/playlist paths).
/// WebDAV credentials live in AccountsService / flutter_secure_storage.
class SettingsService extends ChangeNotifier {
  SettingsService({
    FlutterSecureStorage? secureStorage,
  }) : _secure = secureStorage ?? const FlutterSecureStorage();

  static const _kRetention = 'cache_retention';
  static const _kMusicCacheMaxMb = 'music_cache_max_mb';
  static const _kAppLocale = 'app_locale';
  static const _kThemeMode = 'theme_mode';
  static const _kThemeSeed = 'theme_seed_argb';
  static const int defaultThemeSeedArgb = 0xFF2EC4B6;
  static const _kCustomRetentionHours = 'cache_custom_retention_hours';
  static const _kLibrarySort = 'library_sort_mode';
  static const _kFolderViewMode = 'folder_view_mode'; // legacy global
  static const _kFolderViewModes = 'folder_view_modes_json';
  static const _kMangaViewModes = 'manga_view_modes_json';
  static const _kMusicViewModes = 'music_view_modes_json';
  static const _kMangaCacheMaxMb = 'manga_cache_max_mb';
  static const _kMangaRetention = 'manga_cache_retention';
  static const _kMangaCustomRetentionHours =
      'manga_cache_custom_retention_hours';
  static const _kMangaReadMode = 'manga_read_mode';
  static const _kPlaylistSyncEnabled = 'playlist_sync_enabled';
  static const _kCoverThumbSize = 'cover_thumb_size';
  static const _kFileTypeConfig = 'file_type_config_json';
  static const _kMusicTapAction = 'music_tap_action';
  static const _kVideoTapAction = 'video_tap_action';
  static const _kFileActionConfig = 'file_action_config_json';
  static const _kHomeTab = 'home_tab_index';
  static const _kHomeTabFoldersV024 = 'home_tab_v024_folders_inserted';
  static const _kHomeTabMangaV025 = 'home_tab_v025_manga_inserted';
  static const _kNetworkRememberLastPath = 'network_remember_last_path';

  /// Legacy prefs key; path is no longer persisted (scrubbed on [init]).
  static const _kNetworkLastPath = 'network_last_path';
  static const _kVideoLeftDoubleTap = 'video_left_double_tap';
  static const _kVideoRightDoubleTap = 'video_right_double_tap';
  static const _kVideoLongPress = 'video_long_press';
  static const _kVideoBackgroundPlayback = 'video_background_playback';
  static const _kVideoPipEnabled = 'video_pip_enabled';
  static const _kVideoHardwareDecoding = 'video_hardware_decoding';
  static const _kVideoBufferSizeMb = 'video_buffer_size_mb';
  static const _kVideoReadAheadSeconds = 'video_readahead_seconds';
  static const _kVideoLavfBufferKb = 'video_lavf_buffer_kb';
  static const _kProxyCacheMb = 'proxy_cache_mb';
  static const _kProxyDirectLinkVideo = 'proxy_direct_link_video';
  static const _kVideoLongPressRate = 'video_long_press_rate';
  static const _kVideoLastRate = 'video_last_rate';
  static const _kVideoConfirmExit = 'video_confirm_exit';

  /// 断点续传的半截文件（.part）保留上限：时长与总体积。
  static const _kDownloadPartMaxAgeHours = 'download_part_max_age_hours';
  static const _kDownloadPartMaxMb = 'download_part_max_mb';
  static const _kVideoSubtitlePosition = 'video_subtitle_position';
  static const _kVideoSubtitleOffset = 'video_subtitle_offset';
  static const _kVideoSubtitleFontSize = 'video_subtitle_font_size';
  static const _kVideoAutoSubtitle = 'video_auto_subtitle';
  static const _kVideoSubtitleSubdirEnabled = 'video_subtitle_subdir_enabled';
  static const _kVideoSubtitleSubdir = 'video_subtitle_subdir';
  static const _kShareTagRenameEnabled = 'share_tag_rename_enabled';
  static const _kShareTagRenamePattern = 'share_tag_rename_pattern';
  static const _kSyncRemoteRoot = 'sync_remote_root';
  static const _kSyncEncryptPassword = 'sync_encrypt_password';
  static const _kLibraryRebuildHint = 'library_rebuild_hint_fragments';
  static const _kSyncInterval = 'sync_interval';
  static const _kVaultPassphrase = 'vault_passphrase';
  static const _kDeviceId = 'sync_device_id';
  static const _kSnackDuration = 'snack_duration';
  static const _kDownloadNotifications = 'download_notifications';
  static const _kDownloadKeepAlive = 'download_keep_alive';
  static const _kDownloadNomedia = 'download_nomedia';
  static const _kUseCustomDownloadDir = 'use_custom_download_dir';
  static const _kCustomDownloadTreeUri = 'custom_download_tree_uri';
  static const _kCustomDownloadDisplayName = 'custom_download_display_name';
  static const _kMusicStreamPlayMode = 'music_stream_play_mode';
  static const _kMusicDefaultStream = 'music_default_stream';
  static const _kAudioStreamingEnabled = 'audio_streaming_enabled';
  static const _kAudioScanSubdirs = 'audio_scan_subdirs';
  static const _kAudioPlaylistMaxDepth = 'audio_playlist_max_depth';
  static const _kAudioStreamSidecarCover = 'audio_stream_sidecar_cover';
  static const _kAudioStreamSidecarNames = 'audio_stream_sidecar_names';
  static const _kAudioStreamPrefetchBackward = 'audio_stream_prefetch_backward';
  static const _kAudioStreamPrefetchForward = 'audio_stream_prefetch_forward';
  static const _kVideoScanSubdirs = 'video_scan_subdirs';
  static const _kVideoPlaylistMaxDepth = 'video_playlist_max_depth';

  /// DLNA/UPnP transcode preferences.
  static const _kDlnaRemuxContainer = 'dlna_remux_container';
  static const _kDlnaTranscodeVideo = 'dlna_transcode_video';
  static const _kDlnaTranscodeAudio = 'dlna_transcode_audio';
  static const _kDlnaDefaultTranscodePreset = 'dlna_default_transcode_preset';

  /// MKV/MKA 全部直通（不转码）。默认**开**。键 `dlna_mkv_passthrough`。
  static const _kDlnaMkvPassthrough = 'dlna_mkv_passthrough';

  /// 投屏默认直通（不转码）。默认**关**。键 `dlna_default_direct`。
  static const _kDlnaDefaultDirect = 'dlna_default_direct';

  /// HLS VOD transcode cache budget (MiB). Consumed by the DLNA session config
  /// as `cache_budget_mb` (contract hls-vod-transcode-cache §3.5).
  static const _kTranscodeCacheBudgetMb = 'transcode_cache_budget_mb';

  /// Media-library scrape (scan task). Independent from playlist prefs.
  static const _kMediaScanRecursive = 'media_scan_recursive';
  static const _kMediaScanMaxDepth = 'media_scan_max_depth';

  /// Manga library walk (99 §19): scan (containers) vs create (images) are separate.
  static const _kMangaScanSubdirs = 'manga_scan_subdirs';
  static const _kMangaScanMaxDepth = 'manga_scan_max_depth';
  static const _kMangaCreateSubdirs = 'manga_create_subdirs';
  static const _kMangaCreateMaxDepth = 'manga_create_max_depth';
  static const _kMangaCoverThumbSize = 'manga_cover_thumb_size';

  /// Mutual library mode: false = 手动管理 (default); true = 自动补齐.
  static const _kMusicLibraryAutoBackfill = 'music_library_auto_backfill';

  /// Queue "add" default: false = 插播 (play now), true = append to tail.
  static const _kQueueAddToEnd = 'queue_add_to_end';

  /// When true, play-trigger only runs if track path is under a bound root.
  static const _kMusicLibraryBackfillBindRoots =
      'music_library_backfill_bind_roots';

  /// JSON list of [MusicLibraryBackfillRoot] for auto scrape roots.
  static const _kMusicLibraryBackfillRoots = 'music_library_backfill_roots';
  static const _kImageSlideshow = 'image_slideshow_enabled';
  static const _kImageSlideshowSeconds = 'image_slideshow_interval_seconds';
  static const _kImageSlideshowLoop = 'image_slideshow_loop';
  static const _kImageFit = 'image_fit';
  static const _kImagePageTurn = 'image_page_turn';
  static const _kImageTapDeadZone = 'image_tap_dead_zone';
  static const _kImageTapHorizDead = 'image_tap_horiz_dead';
  static const _kImageTapCenterSize = 'image_tap_center_size';
  static const _kImagePrefetch = 'image_prefetch_count';
  static const _kImageScanSubdirs = 'image_scan_subdirs';
  static const _kImageScanMaxDepth = 'image_scan_max_depth';

  /// **One** destination 网盘 for 凭证 / 歌单 / 音乐库 / 备份.
  static const _kSyncAccountId = 'sync_account_id';

  /// Keys older installs used to store one destination per feature. Read once,
  /// for migration only — nothing writes them any more.
  static const _kLegacySyncAccountKeys = [
    'sync_credentials_account_id',
    'sync_playlists_account_id',
    'sync_library_account_id',
    'sync_backup_account_id',
  ];

  /// Default custom retention: 30 days.
  static const int defaultCustomRetentionHours = 24 * 30;

  /// Clamp custom retention to [1 hour, 10 years].
  static const int minCustomRetentionHours = 1;
  static const int maxCustomRetentionHours = 24 * 365 * 10;


  /// Video streaming buffer clamp [8 MB, 512 MB]; default 64 MB.
  static const int minVideoBufferMb = VideoBufferSettings.minMb;
  static const int maxVideoBufferMb = VideoBufferSettings.maxMb;
  static const int defaultVideoBufferMb = VideoBufferSettings.defaultMb;
  static const List<int> videoBufferPresets = VideoBufferSettings.presets;

  /// libmpv `demuxer-readahead-secs` clamp [1 s, 60 s]; default 5 s.
  static const int minVideoReadAheadSeconds =
      VideoReadAheadSettings.minSeconds;
  static const int maxVideoReadAheadSeconds =
      VideoReadAheadSettings.maxSeconds;
  static const int defaultVideoReadAheadSeconds =
      VideoReadAheadSettings.defaultSeconds;
  static const List<int> videoReadAheadPresets =
      VideoReadAheadSettings.presets;

  /// libmpv `demuxer-lavf-buffersize` clamp [32 KiB, 10 MiB]; default 32 KiB
  /// (libmpv's own default).
  static const int minVideoLavfBufferKb = VideoLavfBufferSettings.minKb;
  static const int maxVideoLavfBufferKb = VideoLavfBufferSettings.maxKb;
  static const int defaultVideoLavfBufferKb =
      VideoLavfBufferSettings.defaultKb;
  static const List<int> videoLavfBufferPresets =
      VideoLavfBufferSettings.presets;

  /// In-process Rust proxy byte-range cache budget, in MB.
  static const int minProxyCacheMb = ProxyCacheSettings.minMb;
  static const int maxProxyCacheMb = ProxyCacheSettings.maxMb;
  static const int defaultProxyCacheMb = ProxyCacheSettings.defaultMb;
  static const List<int> proxyCachePresets = ProxyCacheSettings.presets;

  static const int defaultDownloadPartMaxAgeHours = 72;
  static const int defaultDownloadPartMaxMb = 2048;

  /// Video playback-rate slider range (0.5×–3.0×).
  static const double minVideoRate = 0.5;
  static const double maxVideoRate = 3.0;

  /// Slider granularity: (3.0 - 0.5) / 0.05 = 50 steps.
  static const int videoRateDivisions = 50;

  /// Same-directory cover base names, comma or space separated.
  /// The audio file stem is always tried in addition to this list.
  static const String defaultSidecarNames = 'cover, folder, front, album';

  /// How many tracks before (backward) and after (forward) the current one
  /// the stream page prefetches. 0 disables that direction.
  static const int defaultStreamPrefetch = 1;
  static const int minStreamPrefetch = 0;
  static const int maxStreamPrefetch = 5;

  static int clampStreamPrefetch(int value) {
    if (value < minStreamPrefetch) return minStreamPrefetch;
    if (value > maxStreamPrefetch) return maxStreamPrefetch;
    return value;
  }

  /// Image viewer. Slideshow starts off. Prefetch count is neighbors on
  /// EACH side (previous N and next N), clamped so a large album cannot be
  /// decoded all at once.
  static const bool defaultImageSlideshow = false;
  static const int defaultImageSlideshowSeconds = 3;
  static const int minImageSlideshowSeconds = 1;
  static const int maxImageSlideshowSeconds = 30;
  static const bool defaultImageSlideshowLoop = true;
  static const String imageFitContain = 'contain';
  static const String imageFitCover = 'cover';
  static const int defaultImagePrefetchCount = 1;
  static const int minImagePrefetchCount = 1;
  static const int maxImagePrefetchCount = 20;

  /// Long-press speed boost default (temporary 2× while the finger is down).
  static const double defaultVideoLongPressRate = 2.0;
  static const List<double> videoLongPressRatePresets = [
    1.25,
    1.5,
    2.0,
    2.5,
    3.0,
  ];

  /// Distance (dp) between subtitles and the video picture's lower edge when
  /// [VideoSubtitlePosition.insideVideo] is selected. Tune this if subtitles sit
  /// too close to (or too far from) the bottom of the frame.
  static const double defaultVideoSubtitleOffset = 24.0;
  static const double minVideoSubtitleOffset = 0.0;
  static const double maxVideoSubtitleOffset = 160.0;

  /// Subtitle font size (sp) / line height, adjustable because phones and TV-ish
  /// viewing distances differ a lot.
  static const double defaultVideoSubtitleFontSize = 16.0;
  static const double minVideoSubtitleFontSize = 10.0;
  static const double maxVideoSubtitleFontSize = 40.0;
  static const List<double> videoSubtitleFontSizePresets = [
    12,
    14,
    16,
    20,
    24,
    30,
  ];

  /// Tag-based share renaming: enabled by default with `作者-标题`.
  static const bool defaultShareTagRename = true;
  static const String defaultShareTagRenamePattern = '{artist}-{title}';

  /// Unified remote root on the WebDAV server: 凭证 / 歌单 / 音乐库 / 备份 all
  /// hang below this one directory.
  static const String defaultSyncRemoteRoot = '/WebdavMediaManager/';

  final FlutterSecureStorage _secure;
  CacheRetention _retention = CacheRetention.oneWeek;

  /// 0 = unlimited. Capacity cap for music_cache in megabytes.
  int _musicCacheMaxMb = 0;
  int _customRetentionHours = defaultCustomRetentionHours;
  LibrarySortMode _librarySort = LibrarySortMode.byAlbumTrack;

  /// Per-folder browse density. Key ``root`` for virtual root; else folder id.
  final Map<String, FolderViewMode> _folderViewModes = {};
  final Map<String, FolderViewMode> _mangaViewModes = {};
  final Map<String, FolderViewMode> _musicViewModes = {};
  int _mangaCacheMaxMb = 0;

  /// Manga cache expiry window. Deliberately separate from the music one:
  /// each library owns its cache settings.
  CacheRetention _mangaRetention = CacheRetention.oneWeek;
  int _mangaCustomRetentionHours = defaultCustomRetentionHours;
  MangaReadMode _mangaReadMode = MangaReadMode.stream;
  bool _playlistSyncEnabled = true;
  int _coverThumbSize = coverThumbSize;
  FileTypeConfig _fileTypes = FileTypeConfig();
  MusicTapAction _musicTapAction = MusicTapAction.download;
  VideoTapAction _videoTapAction = VideoTapAction.open;

  /// 统一文件动作模型（T1）：按后缀类别决定单击行为。
  ///
  /// 旧的 [musicTapAction] / [videoTapAction] 保留为**兼容读**：没有新配置
  /// 的旧安装会按它们迁移一次，之后两者不再参与判定。
  FileActionConfig _fileActions = FileActionConfig();
  int _homeTab = 0;
  bool _networkRememberLastPath = false;
  String _networkLastPath = '/';
  VideoGestureAction _videoLeftDoubleTap = VideoGestureAction.back10s;
  VideoGestureAction _videoRightDoubleTap = VideoGestureAction.forward10s;
  VideoGestureAction _videoLongPress = VideoGestureAction.toggleRate2x;
  bool _videoBackgroundPlayback = true;
  MusicStreamPlayMode _musicStreamPlayMode = MusicStreamPlayMode.sequential;
  bool _audioStreamingEnabled = false;
  bool _musicDefaultStream = true;
  bool _audioScanSubdirs = false;
  int _audioPlaylistMaxDepth = 1;
  bool _audioStreamSidecarCover = false;
  String _audioStreamSidecarNames = defaultSidecarNames;
  int _audioStreamPrefetchBackward = defaultStreamPrefetch;
  int _audioStreamPrefetchForward = defaultStreamPrefetch;
  bool _videoScanSubdirs = false;
  int _videoPlaylistMaxDepth = 1;

  /// Scrape defaults: recursive ON, depth 1 (independent of playlist prefs).
  bool _mediaScanRecursive = true;
  int _mediaScanMaxDepth = 1;
  bool _mangaScanSubdirs = true;
  int _mangaScanMaxDepth = 1;
  bool _mangaCreateSubdirs = true;
  int _mangaCreateMaxDepth = 1;
  int _mangaCoverThumbSize = 500;
  bool _musicLibraryAutoBackfill = false;
  bool _queueAddToEnd = false;
  bool _musicLibraryBackfillBindRoots = false;
  List<MusicLibraryBackfillRoot> _musicLibraryBackfillRoots = const [];
  bool _imageSlideshowEnabled = defaultImageSlideshow;
  int _imageSlideshowIntervalSeconds = defaultImageSlideshowSeconds;
  bool _imageSlideshowLoop = defaultImageSlideshowLoop;
  String _imageFit = imageFitContain;
  String _imagePageTurn = PageTurnDirection.rtl;
  double _imageTapDeadZone = 0.15;
  double _imageTapHorizDead = 0.0;
  double _imageTapCenterSize = 0.33;
  int _imagePrefetchCount = defaultImagePrefetchCount;
  bool _imageScanSubdirs = false;
  int _imageScanMaxDepth = WalkOptions.defaultMaxDepth;
  bool _videoPipEnabled = false;
  bool _videoHardwareDecoding = true;
  int _videoBufferSizeMb = defaultVideoBufferMb;
  int _videoReadAheadSeconds = defaultVideoReadAheadSeconds;
  int _videoLavfBufferKb = defaultVideoLavfBufferKb;
  int _proxyCacheMb = defaultProxyCacheMb;
  bool _proxyDirectLinkVideoEnabled = false;
  int _downloadPartMaxAgeHours = defaultDownloadPartMaxAgeHours;
  int _downloadPartMaxMb = defaultDownloadPartMaxMb;
  double _videoLongPressRate = defaultVideoLongPressRate;
  double _videoLastRate = 1.0;
  bool _videoConfirmExit = false;
  VideoSubtitlePosition _videoSubtitlePosition = VideoSubtitlePosition.visible;
  double _videoSubtitleOffset = defaultVideoSubtitleOffset;
  double _videoSubtitleFontSize = defaultVideoSubtitleFontSize;
  bool _videoAutoSubtitle = true;
  bool _videoSubtitleSubdirEnabled = false;
  String _videoSubtitleSubdir = 'sub';
  bool _shareTagRenameEnabled = defaultShareTagRename;
  String _shareTagRenamePattern = defaultShareTagRenamePattern;
  String _syncRemoteRoot = defaultSyncRemoteRoot;
  bool _syncEncryptPassword = true;

  /// Cloud-library fragment count at which the sync screen suggests a rebuild.
  int _libraryRebuildHintFragments = defaultLibraryRebuildHintFragments;

  /// How often the background scan runs; [SyncInterval.off] (the default)
  /// disables it entirely.
  SyncInterval _syncInterval = SyncIntervalX.fallback;

  /// User-chosen credential-vault key (see [vaultPassphrase]).
  String _vaultPassphrase = '';

  /// Stable id of this install; only used to break exact rev ties.
  String _deviceId = '';


  /// How long in-app messages stay on screen.
  SnackDuration _snackMode = SnackDuration.normal;

  /// Whether the download queue posts system notifications.
  bool _downloadNotifications = true;

  /// Whether downloads keep a dataSync foreground service while the queue runs.
  /// Default on. Off means today's behavior (no FGS, foreground retry cap).
  bool _downloadKeepAlive = true;

  /// 公共下载目录是否写入 `.nomedia`。默认关，已有安装保持可被媒体库扫描。
  bool _downloadNomedia = false;

  /// SAF 自定义下载目录（本机，不进备份）
  bool _useCustomDownloadDir = false;
  String? _customDownloadTreeUri;
  String? _customDownloadDisplayName;

  /// The single 网盘 every sync feature (凭证 / 歌单 / 音乐库 / 备份) writes to;
  /// null means「跟随当前选中的网盘」.
  String? _syncAccountId;
  AppLocalePreference _appLocale = AppLocalePreference.system;
  AppThemeMode _appThemeMode = AppThemeMode.system;
  int _themeSeedArgb = defaultThemeSeedArgb;
  bool _loaded = false;

  /// Current UI language preference; null Locale means follow the system.
  AppLocalePreference get appLocale => _appLocale;

  Future<void> setAppLocale(AppLocalePreference value) async {
    if (value == _appLocale) return;
    _appLocale = value;
    RustCoreService.kvSet(_kAppLocale, value.storageKey);
    notifyListeners();
  }

  /// Light / dark / follow system. Unset installs stay light.
  AppThemeMode get appThemeMode => _appThemeMode;

  ThemeMode get themeMode => _appThemeMode.themeMode;

  Future<void> setAppThemeMode(AppThemeMode value) async {
    if (value == _appThemeMode) return;
    _appThemeMode = value;
    RustCoreService.kvSet(_kThemeMode, value.storageKey);
    notifyListeners();
  }

  /// One opaque ARGB seed. Light and dark schemes are generated from it.
  Color get themeSeed => Color(_themeSeedArgb);

  int get themeSeedArgb => _themeSeedArgb;

  Future<void> setThemeSeed(Color value) async {
    final argb = value.toARGB32() | 0xFF000000;
    if (argb == _themeSeedArgb) return;
    _themeSeedArgb = argb;
    RustCoreService.kvSet(_kThemeSeed, argb.toString());
    notifyListeners();
  }

  CacheRetention get retention => _retention;

  /// Max music_cache size in MB; 0 means unlimited.
  int get musicCacheMaxMb => _musicCacheMaxMb;

  int get musicCacheMaxBytes =>
      _musicCacheMaxMb <= 0 ? 0 : _musicCacheMaxMb * 1024 * 1024;
  Duration get customRetentionDuration =>
      Duration(hours: _customRetentionHours);
  int get customRetentionHours => _customRetentionHours;
  LibrarySortMode get librarySort => _librarySort;

  /// View mode for [folderId]; null/`root` = virtual 「我的文件夹」 root.
  FolderViewMode folderViewModeFor(String? folderId) {
    final key = folderId ?? 'root';
    return _folderViewModes[key] ?? FolderViewMode.list;
  }

  @Deprecated('Use folderViewModeFor')
  FolderViewMode get folderViewMode => folderViewModeFor(null);

  /// Manga library sub-tab view: `series` / `manga` / `author`. Default list.
  FolderViewMode mangaViewModeFor(String tabKey) =>
      _mangaViewModes[tabKey] ?? FolderViewMode.list;

  /// Music library sub-tab view: `albums` / `artists` / `titles` / `genres`.
  FolderViewMode musicViewModeFor(String tabKey) =>
      _musicViewModes[tabKey] ?? FolderViewMode.list;

  /// Max manga_cache size in MB; 0 = unlimited.
  int get mangaCacheMaxMb => _mangaCacheMaxMb;

  int get mangaCacheMaxBytes =>
      _mangaCacheMaxMb <= 0 ? 0 : _mangaCacheMaxMb * 1024 * 1024;

  /// Expiry window applied to the music cache.
  CacheExpiryPolicy get musicCacheExpiryPolicy => CacheExpiryPolicy(
    retention: _retention,
    customDuration: customRetentionDuration,
  );

  /// Expiry window applied to the manga cache —独立于音乐缓存。
  CacheRetention get mangaRetention => _mangaRetention;

  int get mangaCustomRetentionHours => _mangaCustomRetentionHours;

  Duration get mangaCustomRetentionDuration =>
      Duration(hours: _mangaCustomRetentionHours);

  CacheExpiryPolicy get mangaCacheExpiryPolicy => CacheExpiryPolicy(
    retention: _mangaRetention,
    customDuration: mangaCustomRetentionDuration,
  );

  /// Default way of opening a comic container: stream it, or cache the
  /// whole archive first. The reader falls back to a prompt either way.
  MangaReadMode get mangaReadMode => _mangaReadMode;

  /// WebDAV root shared by 凭证 / 歌单 / 音乐库 / 备份 (设置 → 同步与备份 →
  /// 远端路径). Every other cloud path is derived from it.
  String get syncRemoteRoot => _syncRemoteRoot;

  /// Cloud paths under [syncRemoteRoot], resolved by Core.
  ///
  /// Core owns the directory names (it writes them); Dart only displays them
  /// and hands the backup subtree back to the backup FFI. A second copy here
  /// drifted once already — Dart still advertised `credentials.json` after the
  /// engine moved to `accounts.wdmcv`.
  Map<String, String> get _syncLayout {
    final root = syncRemoteRoot;
    final cached = _syncLayoutCache;
    if (cached != null && _syncLayoutRoot == root) return cached;
    final paths = RustCoreService.syncLayout(root);
    if (paths == null) {
      throw StateError('Core sync layout unavailable for $root');
    }
    _syncLayoutRoot = root;
    _syncLayoutCache = paths;
    return paths;
  }

  String? _syncLayoutRoot;
  Map<String, String>? _syncLayoutCache;

  /// `<远端路径>accounts.wdmcv` — the account/credential snapshot.
  String get credentialsRemotePath => _syncLayout['credentials']!;

  /// `<远端路径>playlists/` — playlist documents and deletion packs.
  String get playlistRemotePath => '${_syncLayout['playlists']!}/';

  /// `<远端路径>library/` — parent of every cloud library kind.
  String get libraryRootRemotePath => '${_syncLayout['library']!}/';

  /// `<远端路径>library/music/` — music index.json plus the binary shards.
  String get libraryRemotePath => '${_syncLayout['library_music']!}/';

  /// `<远端路径>library/manga/` — manga index.json, shards and progress.json.
  String get mangaLibraryRemotePath => '${_syncLayout['library_manga']!}/';

  /// `<远端路径>library/folders/` — the user-folder overlay (`folders.json`).
  ///
  /// The overlay is a Dart feature (Core has no folders entity), so the child
  /// name lives here; the `library/` parent still comes from the Core layout.
  String get foldersRemotePath => '${libraryRootRemotePath}folders/';

  /// `<远端路径>backup/` — 全部备份 archives.
  String get backupRemotePath => '${_syncLayout['backup']!}/';

  bool get playlistSyncEnabled => _playlistSyncEnabled;

  /// Square edge (px) for newly compressed cover thumbs.
  int get coverThumbSizePx => _coverThumbSize;
  FileTypeConfig get fileTypes => _fileTypes;
  MusicTapAction get musicTapAction => _musicTapAction;
  VideoTapAction get videoTapAction => _videoTapAction;
  FileActionConfig get fileActions => _fileActions;
  int get homeTab => _homeTab;
  bool get networkRememberLastPath => _networkRememberLastPath;
  String get networkLastPath => _networkLastPath;
  VideoGestureAction get videoLeftDoubleTap => _videoLeftDoubleTap;
  VideoGestureAction get videoRightDoubleTap => _videoRightDoubleTap;
  VideoGestureAction get videoLongPress => _videoLongPress;
  bool get videoBackgroundPlayback => _videoBackgroundPlayback;
  bool get videoPipEnabled => _videoPipEnabled;
  bool get videoHardwareDecoding => _videoHardwareDecoding;
  int get videoBufferSizeMb => _videoBufferSizeMb;

  /// Seconds of video libmpv keeps buffered ahead (`demuxer-readahead-secs`).
  int get videoReadAheadSeconds => _videoReadAheadSeconds;

  /// Bytes per HTTP range read (`demuxer-lavf-buffersize`, in KiB).
  int get videoLavfBufferKb => _videoLavfBufferKb;

  /// Budget of the in-process Rust proxy byte-range cache, in MB.
  int get proxyCacheMb => _proxyCacheMb;

  /// Route direct-link (non-MustProxy) video playback through the local
  /// Rust proxy. Off by default: the proxy costs a local memory copy but
  /// turns libmpv's latency-bound small HTTP reads into 4 MiB block reads.
  bool get proxyDirectLinkVideoEnabled => _proxyDirectLinkVideoEnabled;

  int get downloadPartMaxAgeHours => _downloadPartMaxAgeHours;
  int get downloadPartMaxMb => _downloadPartMaxMb;
  /// 流式音乐页的播放模式（单曲循环 / 顺序 / 列表循环）。
  MusicStreamPlayMode get musicStreamPlayMode => _musicStreamPlayMode;

  /// Always on: media-library music default open owns cache vs stream.
  /// Legacy pref kept for backup compatibility but no longer gates UI.
  bool get audioStreamingEnabled => true;

  /// Network-library music tap: stream when true, cache when false.
  bool get musicDefaultStream => _musicDefaultStream;

  FileAction get musicDefaultOpenAction =>
      _musicDefaultStream ? FileAction.streamMusic : FileAction.cacheMusic;

  /// 音乐从网络库打开时的播放列表是否含子目录。默认关。键 `audio_scan_subdirs`。
  /// 与视频播列表、媒体库刮削 prefs **完全独立**。
  bool get audioScanSubdirs => _audioScanSubdirs;

  /// 音乐网络库播放列表最大子目录深度（默认 1）。键 `audio_playlist_max_depth`。
  int get audioPlaylistMaxDepth => _audioPlaylistMaxDepth;

  /// Same-directory images when an audio stream has no embedded picture.
  /// Default off.
  bool get audioStreamSidecarCover => _audioStreamSidecarCover;

  /// Editable base names for [audioStreamSidecarCover].
  String get audioStreamSidecarNames => _audioStreamSidecarNames;

  /// Tracks before the current one (backward). Default 1.
  int get audioStreamPrefetchBackward => _audioStreamPrefetchBackward;

  /// Tracks after the current one (forward). Default 1.
  int get audioStreamPrefetchForward => _audioStreamPrefetchForward;

  /// 视频连播 / 播放列表是否含子目录。默认关。键 `video_scan_subdirs`。
  bool get videoScanSubdirs => _videoScanSubdirs;

  /// 视频播放列表最大子目录深度（默认 1）。键 `video_playlist_max_depth`。
  int get videoPlaylistMaxDepth => _videoPlaylistMaxDepth;

  // --- DLNA / UPnP transcode preferences ---

  /// 重封装容器（MP4，无需重新编码）。默认关。
  bool get dlnaRemuxContainer {
    final v = RustCoreService.kvGet(_kDlnaRemuxContainer);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v == 'true';
    return false;
  }
  set dlnaRemuxContainer(bool v) {
    RustCoreService.kvSet(_kDlnaRemuxContainer, v.toString());
    notifyListeners();
  }

  /// 视频转码为 H.264。默认关。
  bool get dlnaTranscodeVideo {
    final v = RustCoreService.kvGet(_kDlnaTranscodeVideo);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v == 'true';
    return false;
  }
  set dlnaTranscodeVideo(bool v) {
    RustCoreService.kvSet(_kDlnaTranscodeVideo, v.toString());
    notifyListeners();
  }

  /// 音频转码为 AAC。默认关。
  bool get dlnaTranscodeAudio {
    final v = RustCoreService.kvGet(_kDlnaTranscodeAudio);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v == 'true';
    return false;
  }
  set dlnaTranscodeAudio(bool v) {
    RustCoreService.kvSet(_kDlnaTranscodeAudio, v.toString());
    notifyListeners();
  }

  /// DLNA 投屏默认转码预设。键 `dlna_default_transcode_preset`，默认 `'h264'`。
  ///
  /// 直通（`passthrough`）不是转码预设：它只由设备级「直通（不转码）」开关
  /// 表达（`force_direct`）。v13 之前的旧内置 id（`balanced` 等）已从数据库
  /// 删除，读取时一并归一到 [`TranscodePresetCatalog.defaultId`]。
  String get dlnaDefaultTranscodePreset {
    final v = RustCoreService.kvGet(_kDlnaDefaultTranscodePreset);
    if (v != null &&
        v != 'null' &&
        !v.startsWith('error:') &&
        v.isNotEmpty &&
        !TranscodePresetCatalog.removedBuiltinIds.contains(v)) {
      return v;
    }
    return TranscodePresetCatalog.defaultId;
  }

  set dlnaDefaultTranscodePreset(String v) {
    RustCoreService.kvSet(_kDlnaDefaultTranscodePreset, v);
    notifyListeners();
  }

  /// MKV/MKA 全局直通开关。默认**开**。键 `dlna_mkv_passthrough`。
  ///
  /// `.mkv`/`.mka` 通常带内嵌字幕，转码会丢字幕；开启后这两类容器一律强制
  /// 直通（经本机代理投放原始字节，不经过 FFmpeg），跳过 HLS 转码。
  bool get dlnaMkvPassthrough {
    final v = RustCoreService.kvGet(_kDlnaMkvPassthrough);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v == 'true';
    return true;
  }

  set dlnaMkvPassthrough(bool v) {
    RustCoreService.kvSet(_kDlnaMkvPassthrough, v.toString());
    notifyListeners();
  }

  /// 投屏默认直通（不转码）。默认**关**。键 `dlna_default_direct`。
  ///
  /// 仅作为设备兼容页「直通：不转码」开关的**初始值**：设备级覆盖优先，
  /// 其次读本全局值；用户仍可在本次投屏里改，不做强制。
  bool get dlnaDefaultDirect {
    final v = RustCoreService.kvGet(_kDlnaDefaultDirect);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v == 'true';
    return false;
  }

  set dlnaDefaultDirect(bool v) {
    RustCoreService.kvSet(_kDlnaDefaultDirect, v.toString());
    notifyListeners();
  }

  /// 转码缓存预算默认值（MiB）。
  static const defaultTranscodeCacheBudgetMb = 2048;

  /// HLS 转码缓存预算（MiB）。键 `transcode_cache_budget_mb`，默认 2048。
  ///
  /// 非法值（非数字或 <= 0）回落到默认值。该值随每次 DLNA 会话配置下发为
  /// `cache_budget_mb`，Rust 侧按此预算做 LRU 淘汰。
  int get transcodeCacheBudgetMb {
    final v = RustCoreService.kvGet(_kTranscodeCacheBudgetMb);
    if (v != null && v != 'null' && !v.startsWith('error:')) {
      final parsed = int.tryParse(v.trim());
      if (parsed != null && parsed > 0) return parsed;
    }
    return defaultTranscodeCacheBudgetMb;
  }

  set transcodeCacheBudgetMb(int v) {
    final mb = v > 0 ? v : defaultTranscodeCacheBudgetMb;
    RustCoreService.kvSet(_kTranscodeCacheBudgetMb, mb.toString());
    notifyListeners();
  }

  /// 媒体库刮削是否递归子目录。默认**开**。键 `media_scan_recursive`。
  bool get mediaScanRecursive => _mediaScanRecursive;

  /// 媒体库刮削最大深度（默认 1）。键 `media_scan_max_depth`。
  int get mediaScanMaxDepth => _mediaScanMaxDepth;

  /// 漫画库：扫描容器时是否进子目录。默认开。键 `manga_scan_subdirs`。
  bool get mangaScanSubdirs => _mangaScanSubdirs;

  /// 漫画库：扫描容器最大深度。默认 1。键 `manga_scan_max_depth`。
  int get mangaScanMaxDepth => _mangaScanMaxDepth;

  /// 漫画库：散图建立时是否进子目录。默认开。键 `manga_create_subdirs`。
  bool get mangaCreateSubdirs => _mangaCreateSubdirs;

  /// 漫画库：散图建立最大深度。默认 1。键 `manga_create_max_depth`。
  int get mangaCreateMaxDepth => _mangaCreateMaxDepth;

  /// 漫画封面缩略图边长。0 = 保持原图不缩放。默认 500。键 `manga_cover_thumb_size`。
  int get mangaCoverThumbSizePx => _mangaCoverThumbSize;

  /// 自动补齐模式。默认关 = 手动管理。键 `music_library_auto_backfill`。
  bool get musicLibraryAutoBackfill => _musicLibraryAutoBackfill;

  /// 队列页「添加」的默认位置：false = 插播（默认），true = 追加到末尾。
  bool get queueAddToEnd => _queueAddToEnd;

  /// 绑定路径开关：开则仅当前曲远端路径前缀命中绑定根时才刮削。默认关。
  bool get musicLibraryBackfillBindRoots => _musicLibraryBackfillBindRoots;

  /// 自动补齐绑定的网络根路径（仅绑定开关打开时参与过滤）。
  List<MusicLibraryBackfillRoot> get musicLibraryBackfillRoots =>
      List.unmodifiable(_musicLibraryBackfillRoots);

  /// 图片查看。幻灯片默认关。预取数量是左右各 N 张，不是整本相册。
  bool get imageSlideshowEnabled => _imageSlideshowEnabled;
  int get imageSlideshowIntervalSeconds => _imageSlideshowIntervalSeconds;
  bool get imageSlideshowLoop => _imageSlideshowLoop;
  String get imageFit => _imageFit;

  /// Global page-turn (`ltr` / `rtl`). Default LTR.
  String get imagePageTurn => _imagePageTurn;

  /// Vertical dead-zone fraction (0.0–0.4). Taps in the top/bottom fraction are ignored.
  double get imageTapDeadZone => _imageTapDeadZone;
  double get imageTapHorizDead => _imageTapHorizDead;
  double get imageTapCenterSize => _imageTapCenterSize;
  int get imagePrefetchCount => _imagePrefetchCount;

  /// 图片相册是否扫描子目录。默认关。键 `image_scan_subdirs`。
  bool get imageScanSubdirs => _imageScanSubdirs;

  /// 图片相册扫描子目录的最大深度。默认 1。键 `image_scan_max_depth`。
  int get imageScanMaxDepth => _imageScanMaxDepth;

  /// Temporary playback rate applied while the video screen is long-pressed.
  double get videoLongPressRate => _videoLongPressRate;

  /// Last rate the user picked in the video speed slider.
  double get videoLastRate => _videoLastRate;

  /// Whether leaving the video player asks「确认关闭视频吗？」first.
  bool get videoConfirmExit => _videoConfirmExit;

  /// Where subtitles are drawn (inside the picture / below it / hidden).
  VideoSubtitlePosition get videoSubtitlePosition => _videoSubtitlePosition;

  /// Offset (dp) from the picture's lower edge in
  /// [VideoSubtitlePosition.insideVideo] mode.
  double get videoSubtitleOffset => _videoSubtitleOffset;

  /// Subtitle font size (sp).
  double get videoSubtitleFontSize => _videoSubtitleFontSize;

  /// Scan the video's own directory for sidecar subtitles. Default on.
  bool get videoAutoSubtitle => _videoAutoSubtitle;

  /// Extra depth-1 listing of `<video parent>/<subdir>`. Default off.
  /// Not the same switch as [videoScanSubdirs].
  bool get videoSubtitleSubdirEnabled => _videoSubtitleSubdirEnabled;

  /// Single path segment. Empty means the subdirectory scan stays off.
  String get videoSubtitleSubdir => _videoSubtitleSubdir;

  /// Whether sharing a cached audio file offers a tag-based default name.
  bool get shareTagRenameEnabled => _shareTagRenameEnabled;

  /// Rename pattern, e.g. `{artist}-{title}`; supports `{album}`, `{track}`.
  String get shareTagRenamePattern => _shareTagRenamePattern;

  /// Whether synced/exported WebDAV passwords are encrypted with a passphrase.
  bool get syncEncryptPassword => _syncEncryptPassword;

  /// Cloud-library fragment count (delta + tombstone parts) at which the sync
  /// screen suggests a rebuild. The hint is advisory — nothing is compacted
  /// automatically.
  static const int defaultLibraryRebuildHintFragments = 20;

  /// Choices offered in Settings.
  static const List<int> rebuildHintPresets = [10, 20, 30, 50];

  static int _clampRebuildHint(int value) => value.clamp(2, 500);

  int get libraryRebuildHintFragments => _libraryRebuildHintFragments;

  SyncInterval get syncInterval => _syncInterval;

  Future<void> setSyncInterval(SyncInterval value) async {
    if (value == _syncInterval) return;
    _syncInterval = value;
    RustCoreService.kvSet(_kSyncInterval, value.storageKey);
    notifyListeners();
  }

  Future<void> setLibraryRebuildHintFragments(int value) async {
    final next = _clampRebuildHint(value);
    if (next == _libraryRebuildHintFragments) return;
    _libraryRebuildHintFragments = next;
    RustCoreService.kvSet(_kLibraryRebuildHint, next.toString());
    notifyListeners();
  }

  /// How long in-app messages stay on screen.
  SnackDuration get snackMode => _snackMode;

  /// Whether the download queue posts system notifications.
  bool get downloadNotificationsEnabled => _downloadNotifications;

  /// 后台下载保活。默认开。
  bool get downloadKeepAliveEnabled => _downloadKeepAlive;

  /// 下载目录排除媒体扫描。默认关。
  bool get downloadNomediaEnabled => _downloadNomedia;

  /// SAF 自定义下载目录开关（本机，不进备份）
  bool get useCustomDownloadDir => _useCustomDownloadDir;
  String? get customDownloadTreeUri => _customDownloadTreeUri;
  String? get customDownloadDisplayName => _customDownloadDisplayName;

  /// 自定义目录是否实际生效（开关打开且 uri 非空）
  bool get customDownloadDirActive =>
      _useCustomDownloadDir &&
      _customDownloadTreeUri != null &&
      _customDownloadTreeUri!.isNotEmpty;

  /// 网盘 every sync feature writes to (null → the active account).
  String? get syncAccountId => _syncAccountId;

  bool get loaded => _loaded;

  Future<void> init() async {
    _appLocale = AppLocalePreferenceX.fromStorageKey(
      _readKvString(_kAppLocale),
    );
    _appThemeMode = AppThemeModeX.fromStorageKey(
      _readKvString(_kThemeMode),
    );
    _themeSeedArgb =
        (_readKvInt(_kThemeSeed, defaultThemeSeedArgb)) | 0xFF000000;
    _retention = CacheRetentionX.fromStorageKey(_readKvString(_kRetention));
    _musicCacheMaxMb = (_readKvInt(_kMusicCacheMaxMb, 0)).clamp(
      0,
      1024 * 1024,
    );
    _customRetentionHours = _clampCustomHours(
      _readKvInt(_kCustomRetentionHours, defaultCustomRetentionHours),
    );
    _librarySort = LibrarySortModeX.fromStorageKey(
      _readKvString(_kLibrarySort),
    );
    _folderViewModes.clear();
    final modesJson = _readKvString(_kFolderViewModes);
    if (modesJson != null && modesJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(modesJson);
        if (decoded is Map) {
          for (final e in decoded.entries) {
            final k = e.key?.toString();
            if (k == null || k.isEmpty) continue;
            _folderViewModes[k] = FolderViewModeX.fromStorageKey(
              e.value?.toString(),
            );
          }
        }
      } catch (_) {}
    }
    // Migrate legacy global key into root once.
    if (!_folderViewModes.containsKey('root')) {
      final legacy = _readKvString(_kFolderViewMode);
      if (legacy != null) {
        _folderViewModes['root'] = FolderViewModeX.fromStorageKey(legacy);
      }
    }
    _mangaViewModes.clear();
    final mangaModesJson = _readKvString(_kMangaViewModes);
    if (mangaModesJson != null && mangaModesJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(mangaModesJson);
        if (decoded is Map) {
          for (final e in decoded.entries) {
            final k = e.key?.toString();
            if (k == null || k.isEmpty) continue;
            _mangaViewModes[k] = FolderViewModeX.fromStorageKey(
              e.value?.toString(),
            );
          }
        }
      } catch (_) {}
    }
    _musicViewModes.clear();
    final musicModesJson = _readKvString(_kMusicViewModes);
    if (musicModesJson != null && musicModesJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(musicModesJson);
        if (decoded is Map) {
          for (final e in decoded.entries) {
            final k = e.key?.toString();
            if (k == null || k.isEmpty) continue;
            _musicViewModes[k] = FolderViewModeX.fromStorageKey(
              e.value?.toString(),
            );
          }
        }
      } catch (_) {}
    }
    _mangaCacheMaxMb = (_readKvInt(_kMangaCacheMaxMb, 0)).clamp(
      0,
      1024 * 1024,
    );
    _mangaRetention = CacheRetentionX.fromStorageKey(
      _readKvString(_kMangaRetention),
    );
    _mangaCustomRetentionHours = _clampCustomHours(
      _readKvInt(_kMangaCustomRetentionHours, defaultCustomRetentionHours),
    );
    _mangaReadMode = MangaReadModeX.fromStorageKey(
      _readKvString(_kMangaReadMode),
    );
    _playlistSyncEnabled = _readKvBool(_kPlaylistSyncEnabled, true);
    _coverThumbSize = clampCoverThumbSize(
      _readKvInt(_kCoverThumbSize, coverThumbSize),
    );
    _fileTypes = _readFileTypes();
    _musicTapAction = MusicTapActionX.fromStorageKey(
      _readKvString(_kMusicTapAction),
    );
    _videoTapAction = VideoTapActionX.fromStorageKey(
      _readKvString(_kVideoTapAction),
    );
    _audioStreamingEnabled = true;
    RustCoreService.kvSet(_kAudioStreamingEnabled, true.toString());
    _fileActions = _readFileActions();
    // Ensure suffix-page music actions always allow streamMusic.
    if (!_fileActions.allowMusicStreaming) {
      _fileActions = FileActionConfig(
        actions: _fileActions.actions,
        allowMusicStreaming: true,
      );
    }
    _musicDefaultStream = _readKvBool(_kMusicDefaultStream, false);
    if (_readKvString(_kMusicDefaultStream) == null &&
        _fileActions.music == FileAction.streamMusic) {
      _musicDefaultStream = true;
    }
    if (!(_readKvBool(_kHomeTabFoldersV024, false))) {
      final raw = _readKvInt(_kHomeTab, 0);
      if (raw != 0 || _readKvString(_kHomeTab) != null) {
        // Inserted folders at index 0; shift prior destinations up by one.
        RustCoreService.kvSet(_kHomeTab, (raw + 1).clamp(0, 6).toString());
      }
      RustCoreService.kvSet(_kHomeTabFoldersV024, true.toString());
    }
    if (!(_readKvBool(_kHomeTabMangaV025, false))) {
      final raw = _readKvInt(_kHomeTab, 0);
      if (raw >= 3) {
        // Inserted manga library at index 3; shift network/tasks/settings +1.
        RustCoreService.kvSet(_kHomeTab, (raw + 1).clamp(0, 6).toString());
      }
      RustCoreService.kvSet(_kHomeTabMangaV025, true.toString());
    }
    _homeTab = (_readKvInt(_kHomeTab, 0)).clamp(0, 6);
    // B4: networkRememberLastPath lives in the Rust core settings store, not
    // SharedPreferences. Fall back to prefs on first launch after upgrade (FFI
    // returns null when unavailable / unset), then scrub the legacy prefs key
    // so future writes go only to the core.
    final ffiRemember = RustCoreService.settingsGetNetworkRememberLastPath();
    if (ffiRemember != null) {
      _networkRememberLastPath = ffiRemember;
    } else {
      _networkRememberLastPath =
          _readKvBool(_kNetworkRememberLastPath, false);
    }
    if (_readKvString(_kNetworkRememberLastPath) != null) {
      RustCoreService.kvDelete(_kNetworkRememberLastPath);
    }
    // network_last_path is session-only (in-process via the core's session
    // store). Never restore from prefs / backup; scrub any leftover key from
    // older installs, then seed the core with the default '/'.
    _networkLastPath = '/';
    if (_readKvString(_kNetworkLastPath) != null) {
      RustCoreService.kvDelete(_kNetworkLastPath);
    }
    final ffiLastPath = RustCoreService.settingsGetNetworkLastPath();
    if (ffiLastPath != null && ffiLastPath.isNotEmpty) {
      _networkLastPath = ffiLastPath;
    } else {
      RustCoreService.settingsSetNetworkLastPath(_networkLastPath);
    }
    _videoLeftDoubleTap = VideoGestureActionX.fromStorageKey(
      _readKvString(_kVideoLeftDoubleTap),
    );
    _videoRightDoubleTap = VideoGestureActionX.fromStorageKey(
      _readKvString(_kVideoRightDoubleTap),
    );
    _videoLongPress = VideoGestureActionX.fromStorageKey(
      _readKvString(_kVideoLongPress),
    );
    _videoBackgroundPlayback =
        _readKvBool(_kVideoBackgroundPlayback, true);
    _videoPipEnabled = _readKvBool(_kVideoPipEnabled, false);
    _musicStreamPlayMode = MusicStreamPlayModeX.fromStorageKey(
      _readKvString(_kMusicStreamPlayMode),
    );
    _audioScanSubdirs = _readKvBool(_kAudioScanSubdirs, false);
    _audioPlaylistMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kAudioPlaylistMaxDepth, WalkOptions.defaultMaxDepth),
    );
    _audioStreamSidecarCover =
        _readKvBool(_kAudioStreamSidecarCover, false);
    _audioStreamSidecarNames =
        _readKvString(_kAudioStreamSidecarNames) ?? defaultSidecarNames;
    _audioStreamPrefetchBackward = clampStreamPrefetch(
      _readKvInt(_kAudioStreamPrefetchBackward, defaultStreamPrefetch),
    );
    _audioStreamPrefetchForward = clampStreamPrefetch(
      _readKvInt(_kAudioStreamPrefetchForward, defaultStreamPrefetch),
    );
    _videoScanSubdirs = _readKvBool(_kVideoScanSubdirs, false);
    _videoPlaylistMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kVideoPlaylistMaxDepth, WalkOptions.defaultMaxDepth),
    );
    _mediaScanRecursive = _readKvBool(_kMediaScanRecursive, true);
    _mediaScanMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kMediaScanMaxDepth, WalkOptions.defaultMaxDepth),
    );
    _mangaScanSubdirs = _readKvBool(_kMangaScanSubdirs, true);
    _mangaScanMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kMangaScanMaxDepth, 1),
    );
    _mangaCreateSubdirs = _readKvBool(_kMangaCreateSubdirs, true);
    _mangaCreateMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kMangaCreateMaxDepth, 1),
    );
    _mangaCoverThumbSize = _readKvInt(_kMangaCoverThumbSize, 500);
    _musicLibraryAutoBackfill =
        _readKvBool(_kMusicLibraryAutoBackfill, false);
    _queueAddToEnd = _readKvBool(_kQueueAddToEnd, false);
    // Legacy `music_library_backfill_on_open` ignored: play scrape is always
    // on while auto-backfill is enabled.
    _musicLibraryBackfillBindRoots =
        _readKvBool(_kMusicLibraryBackfillBindRoots, false);
    _musicLibraryBackfillRoots = _readMusicLibraryBackfillRoots();
    _imageSlideshowEnabled =
        _readKvBool(_kImageSlideshow, defaultImageSlideshow);
    _imageSlideshowIntervalSeconds = _clampImageSlideshowSeconds(
      _readKvInt(_kImageSlideshowSeconds, defaultImageSlideshowSeconds),
    );
    _imageSlideshowLoop =
        _readKvBool(_kImageSlideshowLoop, defaultImageSlideshowLoop);
    _imageFit = _normalizeImageFit(_readKvString(_kImageFit));
    _imagePageTurn = PageTurnDirection.normalize(
      _readKvString(_kImagePageTurn),
    );
    _imageTapDeadZone = _readKvDouble(_kImageTapDeadZone, 0.15).clamp(0.0, 0.4);
    _imageTapHorizDead = _readKvDouble(_kImageTapHorizDead, 0.0).clamp(0.0, 0.3);
    _imageTapCenterSize =
        _readKvDouble(_kImageTapCenterSize, 0.33).clamp(0.1, 0.6);
    _imagePrefetchCount = _clampImagePrefetch(
      _readKvInt(_kImagePrefetch, defaultImagePrefetchCount),
    );
    _imageScanSubdirs = _readKvBool(_kImageScanSubdirs, false);
    _imageScanMaxDepth = WalkOptions.clampDepth(
      _readKvInt(_kImageScanMaxDepth, WalkOptions.defaultMaxDepth),
    );
    _videoHardwareDecoding = _readKvBool(_kVideoHardwareDecoding, true);
    _videoBufferSizeMb = _clampBufferMb(
      _readKvInt(_kVideoBufferSizeMb, defaultVideoBufferMb),
    );
    _videoReadAheadSeconds = VideoReadAheadSettings.clampSeconds(
      _readKvInt(_kVideoReadAheadSeconds, defaultVideoReadAheadSeconds),
    );
    _videoLavfBufferKb = VideoLavfBufferSettings.clampKb(
      _readKvInt(_kVideoLavfBufferKb, defaultVideoLavfBufferKb),
    );
    _proxyCacheMb = ProxyCacheSettings.clampMb(
      _readKvInt(_kProxyCacheMb, defaultProxyCacheMb),
    );
    _proxyDirectLinkVideoEnabled = _readKvBool(
      _kProxyDirectLinkVideo,
      false,
    );
    applyProxyCacheBudget();
    _downloadPartMaxAgeHours =
        (_readKvInt(_kDownloadPartMaxAgeHours, defaultDownloadPartMaxAgeHours))
            .clamp(1, 720);
    _downloadPartMaxMb =
        (_readKvInt(_kDownloadPartMaxMb, defaultDownloadPartMaxMb)).clamp(
          64,
          1024 * 64,
        );
    _videoLongPressRate = _clampRate(
      _readKvDouble(_kVideoLongPressRate, defaultVideoLongPressRate),
    );
    _videoLastRate = _clampRate(_readKvDouble(_kVideoLastRate, 1.0));
    _videoConfirmExit = _readKvBool(_kVideoConfirmExit, false);
    _videoSubtitlePosition = VideoSubtitlePositionX.fromStorageKey(
      _readKvString(_kVideoSubtitlePosition),
    );
    _videoSubtitleOffset = _clampSubtitleOffset(
      _readKvDouble(_kVideoSubtitleOffset, defaultVideoSubtitleOffset),
    );
    _videoSubtitleFontSize = _clampSubtitleFontSize(
      _readKvDouble(_kVideoSubtitleFontSize, defaultVideoSubtitleFontSize),
    );
    _videoAutoSubtitle = _readKvBool(_kVideoAutoSubtitle, true);
    _videoSubtitleSubdirEnabled =
        _readKvBool(_kVideoSubtitleSubdirEnabled, false);
    _videoSubtitleSubdir = _readKvString(_kVideoSubtitleSubdir) ?? 'sub';
    _shareTagRenameEnabled =
        _readKvBool(_kShareTagRenameEnabled, defaultShareTagRename);
    _shareTagRenamePattern =
        _readKvString(_kShareTagRenamePattern) ??
        defaultShareTagRenamePattern;
    _syncRemoteRoot =
        _readKvString(_kSyncRemoteRoot) ?? defaultSyncRemoteRoot;
    _syncEncryptPassword = _readKvBool(_kSyncEncryptPassword, true);
    _syncInterval = SyncIntervalX.fromStorageKey(
      _readKvString(_kSyncInterval),
    );
    _libraryRebuildHintFragments = _clampRebuildHint(
      _readKvInt(_kLibraryRebuildHint, defaultLibraryRebuildHintFragments),
    );
    // The vault key lives in secure storage (Keystore), like account passwords.
    try {
      _vaultPassphrase = await _secure.read(key: _kVaultPassphrase) ?? '';
    } catch (e) {
      debugPrint('SettingsService: vault passphrase read failed: $e');
      _vaultPassphrase = '';
    }
    _snackMode = SnackDurationX.fromStorageKey(
      _readKvString(_kSnackDuration),
    );
    // Device id + rev high-water mark: the `rev` clock survives restarts, and an
    // exact tie between two devices is broken by the id.
    _deviceId = _readKvString(_kDeviceId) ?? '';
    if (_deviceId.isEmpty) {
      _deviceId =
          'dev-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}';
      RustCoreService.kvSet(_kDeviceId, _deviceId);
    }
    _downloadNotifications = _readKvBool(_kDownloadNotifications, true);
    _downloadKeepAlive = _readKvBool(_kDownloadKeepAlive, true);
    _downloadNomedia = _readKvBool(_kDownloadNomedia, false);
    // SAF 自定义下载目录（本机，不进备份）
    _useCustomDownloadDir = _readKvBool(_kUseCustomDownloadDir, false);
    _customDownloadTreeUri = _readKvString(_kCustomDownloadTreeUri);
    _customDownloadDisplayName = _readKvString(_kCustomDownloadDisplayName);
    // 启动时 flag 开但 uri 空 → 视为关闭并写回 false
    if (_useCustomDownloadDir &&
        (_customDownloadTreeUri == null || _customDownloadTreeUri!.isEmpty)) {
      _useCustomDownloadDir = false;
      RustCoreService.kvSet(_kUseCustomDownloadDir, false.toString());
    }
    _syncAccountId = _readSyncAccountId();
    _loaded = true;
    notifyListeners();
  }

  /// The single sync destination 网盘.
  ///
  /// Older installs stored one destination per feature; the first non-empty one
  /// is carried over so an existing choice is not silently dropped. Nothing
  /// writes the legacy keys any more.
  String? _readSyncAccountId() {
    final stored = _readKvString(_kSyncAccountId);
    if (stored != null && stored.isNotEmpty) return stored;
    for (final key in _kLegacySyncAccountKeys) {
      final legacy = _readKvString(key);
      if (legacy != null && legacy.isNotEmpty) return legacy;
    }
    return null;
  }

  /// Read a string-valued Wave A setting from the Core KV store.
  /// Returns null when the key is absent or the FFI is unavailable.
  String? _readKvString(String key) {
    final v = RustCoreService.kvGet(key);
    if (v != null && v != 'null' && !v.startsWith('error:')) return v;
    return null;
  }

  /// Read a bool-valued setting from the Core KV store.
  bool _readKvBool(String key, bool fallback) {
    final v = RustCoreService.kvGet(key);
    if (v != null && v != 'null' && !v.startsWith('error:')) {
      return v == 'true';
    }
    return fallback;
  }

  /// Read an int-valued setting from the Core KV store.
  int _readKvInt(String key, int fallback) {
    final v = RustCoreService.kvGet(key);
    if (v != null && v != 'null' && !v.startsWith('error:')) {
      return int.tryParse(v) ?? fallback;
    }
    return fallback;
  }

  /// Read a double-valued setting from the Core KV store.
  double _readKvDouble(String key, double fallback) {
    final v = RustCoreService.kvGet(key);
    if (v != null && v != 'null' && !v.startsWith('error:')) {
      return double.tryParse(v) ?? fallback;
    }
    return fallback;
  }

  FileTypeConfig _readFileTypes() {
    final raw = _readKvString(_kFileTypeConfig);
    if (raw == null || raw.isEmpty) return FileTypeConfig();
    try {
      final json = jsonDecode(raw);
      if (json is Map<String, dynamic>) return FileTypeConfig.fromJson(json);
    } catch (_) {}
    return FileTypeConfig();
  }

  Future<void> setMusicCacheMaxMb(int mb) async {
    _musicCacheMaxMb = mb.clamp(0, 1024 * 1024);
    notifyListeners();
    RustCoreService.kvSet(_kMusicCacheMaxMb, _musicCacheMaxMb.toString());
  }

  Future<void> setRetention(CacheRetention retention) async {
    _retention = retention;
    RustCoreService.kvSet(_kRetention, retention.storageKey);
    notifyListeners();
  }

  /// Persist custom retention window (used when mode is [CacheRetention.custom]).
  Future<void> setCustomRetentionDuration(Duration duration) async {
    _customRetentionHours = _clampCustomHours(duration.inHours);
    // Ensure at least 1 hour even if caller passed sub-hour duration.
    if (duration > Duration.zero && _customRetentionHours < 1) {
      _customRetentionHours = 1;
    }
    RustCoreService.kvSet(_kCustomRetentionHours, _customRetentionHours.toString());
    notifyListeners();
  }

  Future<void> setLibrarySort(LibrarySortMode mode) async {
    _librarySort = mode;
    RustCoreService.kvSet(_kLibrarySort, mode.storageKey);
    notifyListeners();
  }

  Future<void> setFolderViewMode(
    FolderViewMode mode, {
    String? folderId,
  }) async {
    final key = folderId ?? 'root';
    _folderViewModes[key] = mode;
    RustCoreService.kvSet(
      _kFolderViewModes,
      jsonEncode({
        for (final e in _folderViewModes.entries) e.key: e.value.storageKey,
      }),
    );
    notifyListeners();
  }

  Future<void> setMangaViewMode(String tabKey, FolderViewMode mode) async {
    _mangaViewModes[tabKey] = mode;
    RustCoreService.kvSet(
      _kMangaViewModes,
      jsonEncode({
        for (final e in _mangaViewModes.entries) e.key: e.value.storageKey,
      }),
    );
    notifyListeners();
  }

  Future<void> setMusicViewMode(String tabKey, FolderViewMode mode) async {
    _musicViewModes[tabKey] = mode;
    RustCoreService.kvSet(
      _kMusicViewModes,
      jsonEncode({
        for (final e in _musicViewModes.entries) e.key: e.value.storageKey,
      }),
    );
    notifyListeners();
  }

  Future<void> setMangaCacheMaxMb(int mb) async {
    _mangaCacheMaxMb = mb < 0 ? 0 : mb;
    RustCoreService.kvSet(_kMangaCacheMaxMb, _mangaCacheMaxMb.toString());
    notifyListeners();
  }

  Future<void> setMangaRetention(CacheRetention retention) async {
    _mangaRetention = retention;
    RustCoreService.kvSet(_kMangaRetention, retention.storageKey);
    notifyListeners();
  }

  Future<void> setMangaReadMode(MangaReadMode mode) async {
    if (_mangaReadMode == mode) return;
    _mangaReadMode = mode;
    RustCoreService.kvSet(_kMangaReadMode, mode.storageKey);
    notifyListeners();
  }

  /// Persist the manga custom retention window (used by [CacheRetention.custom]).
  Future<void> setMangaCustomRetentionDuration(Duration duration) async {
    _mangaCustomRetentionHours = _clampCustomHours(duration.inHours);
    if (duration > Duration.zero && _mangaCustomRetentionHours < 1) {
      _mangaCustomRetentionHours = 1;
    }
    RustCoreService.kvSet(
      _kMangaCustomRetentionHours,
      _mangaCustomRetentionHours.toString(),
    );
    notifyListeners();
  }

  Future<void> setPlaylistSyncEnabled(bool enabled) async {
    _playlistSyncEnabled = enabled;
    RustCoreService.kvSet(_kPlaylistSyncEnabled, enabled.toString());
    notifyListeners();
  }

  /// Persist square cover-thumb edge. Presets: 100 / 300; custom clamped to
  /// [minCoverThumbSize]–[maxCoverThumbSize]. Applies to NEW thumbs only;
  /// existing files keep old size until re-download/re-ingest (or destroy).
  Future<void> setCoverThumbSize(int size) async {
    _coverThumbSize = clampCoverThumbSize(size);
    RustCoreService.kvSet(_kCoverThumbSize, _coverThumbSize.toString());
    notifyListeners();
  }

  /// 新安装：音乐流式开关默认开。单击动作仍是 [FileAction.cacheMusic]，
  /// 不走 [FileAction.streamMusic]（见 [FileActionCatalog.defaultFor]）。
  ///
  /// 开关默认开只在 `audio_streaming_enabled` 不存在、且没有已保存的动作
  /// 配置或旧单击键时生效。已经存过 `file_action_config_json` 或旧单击键时，
  /// 不改用户选过的动作；开关键缺失则维持旧默认（关），除非 JSON 里还有
  /// legacy 标记。已写入的开关值不会被覆盖。
  bool _resolveAudioStreamingEnabled() {
    if (_readKvString(_kAudioStreamingEnabled) != null) {
      return _readKvBool(_kAudioStreamingEnabled, false);
    }
    final raw = _readKvString(_kFileActionConfig);
    if (raw != null && raw.isNotEmpty) {
      return _legacyMusicStreaming(raw);
    }
    if (_readKvString(_kMusicTapAction) != null ||
        _readKvString(_kVideoTapAction) != null) {
      return false;
    }
    return true;
  }

  /// 读统一动作配置；没有就按旧的 music/video 单击行为迁移一次。
  ///
  /// 迁移只发生一次：写完新键之后旧键不再被读。旧语义 → 新动作：
  /// 音乐 `play`（已缓存则播放，否则下载）与 `download` 都是「缓存音乐」，
  /// 视频 `open` → 流式传输、`download` → 下载。
  /// 完全没有旧键的新安装不走迁移表，直接用出厂默认（音乐是缓存，不是流式）。
  FileActionConfig _readFileActions() {
    final streaming = _resolveAudioStreamingEnabled();
    final raw = _readKvString(_kFileActionConfig);
    if (raw != null && raw.isNotEmpty) {
      try {
        final json = jsonDecode(raw);
        if (json is Map<String, dynamic>) {
          final parsed = FileActionConfig.fromJson(
            json,
            allowMusicStreaming: true,
          );
          if (parsed != null) return parsed;
        }
      } catch (_) {
        // fall through to the legacy migration
      }
      return _legacyFileActions(streaming);
    }
    if (_readKvString(_kMusicTapAction) != null ||
        _readKvString(_kVideoTapAction) != null) {
      return _legacyFileActions(streaming);
    }
    return FileActionConfig(allowMusicStreaming: true);
  }

  FileActionConfig _legacyFileActions(bool streaming) {
    return FileActionConfig(
      allowMusicStreaming: true,
      actions: {
        // 旧音乐语义（download / play）都是「先缓存再播」，统一映射到缓存音乐。
        FileCategory.music: FileAction.cacheMusic,
        FileCategory.video: _videoTapAction == VideoTapAction.download
            ? FileAction.download
            : FileAction.stream,
        FileCategory.cue: FileAction.readCue,
        FileCategory.image: FileAction.viewImage,
        FileCategory.comic: FileAction.addToMangaLibrary,
        FileCategory.other: FileAction.download,
      },
    );
  }

  /// 旧安装的流式开关存在 `file_action_config_json` 的
  /// `experimental_music_streaming` 里，读一次做迁移。
  bool _legacyMusicStreaming(String? rawConfig) {
    if (rawConfig == null || rawConfig.isEmpty) return false;
    try {
      final json = jsonDecode(rawConfig);
      if (json is Map<String, dynamic>) {
        return json['experimental_music_streaming'] as bool? ?? false;
      }
    } catch (_) {
      // 坏配置按默认处理
    }
    return false;
  }

  Future<void> setFileActions(FileActionConfig config) async {
    _fileActions = config.copyWith();
    RustCoreService.kvSet(_kFileActionConfig, jsonEncode(config.toJson()));
    notifyListeners();
  }

  /// 改一个类别的单击行为。
  Future<void> setFileAction(FileCategory category, FileAction action) =>
      setFileActions(_fileActions.withAction(category, action));

  /// 音乐流式传输开关（T6）。旧名保留，避免调用方再找一次。
  Future<void> setExperimentalMusicStreaming(bool enabled) =>
      setAudioStreamingEnabled(enabled);

  Future<void> setFileTypes(FileTypeConfig config) async {
    _fileTypes = config;
    RustCoreService.kvSet(_kFileTypeConfig, jsonEncode(config.toJson()));
    notifyListeners();
  }

  Future<void> setMusicTapAction(MusicTapAction action) async {
    _musicTapAction = action;
    RustCoreService.kvSet(_kMusicTapAction, action.storageKey);
    notifyListeners();
  }

  Future<void> setVideoTapAction(VideoTapAction action) async {
    _videoTapAction = action;
    RustCoreService.kvSet(_kVideoTapAction, action.storageKey);
    notifyListeners();
  }

  Future<void> setHomeTab(int index) async {
    _homeTab = index.clamp(0, 6);
    RustCoreService.kvSet(_kHomeTab, _homeTab.toString());
    notifyListeners();
  }

  Future<void> setNetworkRememberLastPath(bool enabled) async {
    _networkRememberLastPath = enabled;
    // B4: persist to Core settings FFI; remove legacy SharedPreferences key.
    RustCoreService.settingsSetNetworkRememberLastPath(enabled);
    if (_readKvString(_kNetworkRememberLastPath) != null) {
      RustCoreService.kvDelete(_kNetworkRememberLastPath);
    }
    notifyListeners();
  }

  /// Session-only browse cursor for the network library. Not written to
  /// SharedPreferences or backup JSON — cold start always begins at `/`.
  Future<void> setNetworkLastPath(String path) async {
    var p = path.trim();
    if (p.isEmpty) p = '/';
    if (!p.startsWith('/')) p = '/$p';
    _networkLastPath = p;
    // B4: mirror to Core session store (in-process only; no KV write).
    RustCoreService.settingsSetNetworkLastPath(p);
    // Avoid notifyListeners() spam on every folder navigation.
  }

  Future<void> setVideoLeftDoubleTap(VideoGestureAction action) async {
    _videoLeftDoubleTap = action;
    await _persistGesture(_kVideoLeftDoubleTap, action);
  }

  Future<void> setVideoRightDoubleTap(VideoGestureAction action) async {
    _videoRightDoubleTap = action;
    await _persistGesture(_kVideoRightDoubleTap, action);
  }

  Future<void> setVideoLongPress(VideoGestureAction action) async {
    _videoLongPress = action;
    await _persistGesture(_kVideoLongPress, action);
  }

  Future<void> _persistGesture(String key, VideoGestureAction action) async {
    RustCoreService.kvSet(key, action.storageKey);
    notifyListeners();
  }

  Future<void> setMusicStreamPlayMode(MusicStreamPlayMode mode) async {
    _musicStreamPlayMode = mode;
    RustCoreService.kvSet(_kMusicStreamPlayMode, mode.storageKey);
    notifyListeners();
  }

  /// 音乐流式传输开关。旧配置键 `experimental_music_streaming`（存在
  /// `file_action_config_json` 里）保留为**兼容读**，见 [_readFileActions]。
  Future<void> setMusicDefaultStream(bool stream) async {
    _musicDefaultStream = stream;
    RustCoreService.kvSet(_kMusicDefaultStream, stream.toString());
    notifyListeners();
  }

  Future<void> setAudioStreamingEnabled(bool enabled) async {
    // Streaming is always available; ignore off requests from old backups.
    _audioStreamingEnabled = true;
    RustCoreService.kvSet(_kAudioStreamingEnabled, true.toString());
    _fileActions = FileActionConfig(
      actions: _fileActions.actions,
      allowMusicStreaming: true,
    );
    notifyListeners();
  }

  Future<void> setAudioScanSubdirs(bool enabled) async {
    _audioScanSubdirs = enabled;
    RustCoreService.kvSet(_kAudioScanSubdirs, enabled.toString());
    notifyListeners();
  }

  Future<void> setAudioPlaylistMaxDepth(int value) async {
    _audioPlaylistMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kAudioPlaylistMaxDepth, _audioPlaylistMaxDepth.toString());
    notifyListeners();
  }

  Future<void> setAudioStreamSidecarCover(bool enabled) async {
    _audioStreamSidecarCover = enabled;
    RustCoreService.kvSet(_kAudioStreamSidecarCover, enabled.toString());
    notifyListeners();
  }

  Future<void> setAudioStreamSidecarNames(String raw) async {
    _audioStreamSidecarNames = raw;
    RustCoreService.kvSet(_kAudioStreamSidecarNames, raw);
    notifyListeners();
  }

  Future<void> setAudioStreamPrefetchBackward(int value) async {
    _audioStreamPrefetchBackward = clampStreamPrefetch(value);
    RustCoreService.kvSet(
      _kAudioStreamPrefetchBackward,
      _audioStreamPrefetchBackward.toString(),
    );
    notifyListeners();
  }

  Future<void> setAudioStreamPrefetchForward(int value) async {
    _audioStreamPrefetchForward = clampStreamPrefetch(value);
    RustCoreService.kvSet(
      _kAudioStreamPrefetchForward,
      _audioStreamPrefetchForward.toString(),
    );
    notifyListeners();
  }

  Future<void> setVideoScanSubdirs(bool enabled) async {
    _videoScanSubdirs = enabled;
    RustCoreService.kvSet(_kVideoScanSubdirs, enabled.toString());
    notifyListeners();
  }

  Future<void> setVideoPlaylistMaxDepth(int value) async {
    _videoPlaylistMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kVideoPlaylistMaxDepth, _videoPlaylistMaxDepth.toString());
    notifyListeners();
  }

  Future<void> setMediaScanRecursive(bool enabled) async {
    _mediaScanRecursive = enabled;
    RustCoreService.kvSet(_kMediaScanRecursive, enabled.toString());
    notifyListeners();
  }

  Future<void> setMediaScanMaxDepth(int value) async {
    _mediaScanMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kMediaScanMaxDepth, _mediaScanMaxDepth.toString());
    notifyListeners();
  }

  Future<void> setMangaScanSubdirs(bool enabled) async {
    _mangaScanSubdirs = enabled;
    RustCoreService.kvSet(_kMangaScanSubdirs, enabled.toString());
    notifyListeners();
  }

  Future<void> setMangaScanMaxDepth(int value) async {
    _mangaScanMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kMangaScanMaxDepth, _mangaScanMaxDepth.toString());
    notifyListeners();
  }

  Future<void> setMangaCreateSubdirs(bool enabled) async {
    _mangaCreateSubdirs = enabled;
    RustCoreService.kvSet(_kMangaCreateSubdirs, enabled.toString());
    notifyListeners();
  }

  Future<void> setMangaCreateMaxDepth(int value) async {
    _mangaCreateMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kMangaCreateMaxDepth, _mangaCreateMaxDepth.toString());
    notifyListeners();
  }

  /// 0 = 保持原图不缩放；正整数 = 缩放到该边长的正方形（居中裁剪）。
  Future<void> setMangaCoverThumbSize(int size) async {
    _mangaCoverThumbSize = size < 0 ? 0 : size;
    RustCoreService.kvSet(_kMangaCoverThumbSize, _mangaCoverThumbSize.toString());
    notifyListeners();
  }

  Future<void> setMusicLibraryAutoBackfill(bool enabled) async {
    _musicLibraryAutoBackfill = enabled;
    RustCoreService.kvSet(_kMusicLibraryAutoBackfill, enabled.toString());
    notifyListeners();
  }

  Future<void> setQueueAddToEnd(bool enabled) async {
    _queueAddToEnd = enabled;
    RustCoreService.kvSet(_kQueueAddToEnd, enabled.toString());
    notifyListeners();
  }

  Future<void> setMusicLibraryBackfillBindRoots(bool enabled) async {
    _musicLibraryBackfillBindRoots = enabled;
    RustCoreService.kvSet(_kMusicLibraryBackfillBindRoots, enabled.toString());
    notifyListeners();
  }

  Future<void> setMusicLibraryBackfillRoots(
    List<MusicLibraryBackfillRoot> roots,
  ) async {
    final deduped = <String, MusicLibraryBackfillRoot>{};
    for (final r in roots) {
      if (r.accountId.isEmpty) continue;
      // Re-parse so path normalization matches [MusicLibraryBackfillRoot.fromJson].
      final normalized = MusicLibraryBackfillRoot.fromJson(r.toJson());
      if (normalized.accountId.isEmpty) continue;
      deduped[normalized.identityKey] = normalized;
    }
    _musicLibraryBackfillRoots = deduped.values.toList(growable: false);
    RustCoreService.kvSet(
      _kMusicLibraryBackfillRoots,
      jsonEncode([for (final r in _musicLibraryBackfillRoots) r.toJson()]),
    );
    notifyListeners();
  }

  Future<void> addMusicLibraryBackfillRoot(
    MusicLibraryBackfillRoot root,
  ) async {
    await setMusicLibraryBackfillRoots([..._musicLibraryBackfillRoots, root]);
  }

  Future<void> removeMusicLibraryBackfillRoot(
    MusicLibraryBackfillRoot root,
  ) async {
    await setMusicLibraryBackfillRoots([
      for (final r in _musicLibraryBackfillRoots)
        if (r != root) r,
    ]);
  }

  List<MusicLibraryBackfillRoot> _readMusicLibraryBackfillRoots() {
    final raw = _readKvString(_kMusicLibraryBackfillRoots);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      final out = <MusicLibraryBackfillRoot>[];
      final seen = <String>{};
      for (final item in decoded) {
        if (item is! Map) continue;
        final root = MusicLibraryBackfillRoot.fromJson(
          Map<String, dynamic>.from(item),
        );
        if (root.accountId.isEmpty) continue;
        if (!seen.add(root.identityKey)) continue;
        out.add(root);
      }
      return out;
    } catch (_) {
      return const [];
    }
  }

  /// Walk options for video playlist / 连播 (prefs: video_scan_subdirs + video_playlist_max_depth).
  WalkOptions get videoPlaylistWalkOptions => WalkOptions(
    includeSubdirs: videoScanSubdirs,
    maxDepth: videoPlaylistMaxDepth,
  );

  /// Walk options for music opened from the network library.
  WalkOptions get audioPlaylistWalkOptions => WalkOptions(
    includeSubdirs: audioScanSubdirs,
    maxDepth: audioPlaylistMaxDepth,
  );

  /// Walk options for media-library scrape tasks (executor lands later).
  WalkOptions get mediaScanWalkOptions => WalkOptions(
    includeSubdirs: mediaScanRecursive,
    maxDepth: mediaScanMaxDepth,
  );

  /// Comic-container recursive scan (CBZ/…). Independent from image 建立.
  WalkOptions get mangaScanWalkOptions => WalkOptions(
    includeSubdirs: mangaScanSubdirs,
    maxDepth: mangaScanMaxDepth,
  );

  /// Loose-image 建立 (merge / per-dir). Independent from container 扫描.
  WalkOptions get mangaCreateWalkOptions => WalkOptions(
    includeSubdirs: mangaCreateSubdirs,
    maxDepth: mangaCreateMaxDepth,
    // Passed through to the build payload: the worker must not fall back to a
    // smaller fuse than the walk helpers use.
    maxEntries: kMangaBuildMaxEntries,
  );

  /// 图片查看的子目录扫描。独立于漫画扫描。
  WalkOptions get imageScanWalkOptions => WalkOptions(
    includeSubdirs: imageScanSubdirs,
    maxDepth: imageScanMaxDepth,
  );

  Future<void> setImageSlideshowEnabled(bool enabled) async {
    _imageSlideshowEnabled = enabled;
    RustCoreService.kvSet(_kImageSlideshow, enabled.toString());
    notifyListeners();
  }

  Future<void> setImageSlideshowIntervalSeconds(int seconds) async {
    _imageSlideshowIntervalSeconds = _clampImageSlideshowSeconds(seconds);
    RustCoreService.kvSet(
      _kImageSlideshowSeconds,
      _imageSlideshowIntervalSeconds.toString(),
    );
    notifyListeners();
  }

  Future<void> setImageSlideshowLoop(bool enabled) async {
    _imageSlideshowLoop = enabled;
    RustCoreService.kvSet(_kImageSlideshowLoop, enabled.toString());
    notifyListeners();
  }

  Future<void> setImageFit(String fit) async {
    _imageFit = _normalizeImageFit(fit);
    RustCoreService.kvSet(_kImageFit, _imageFit);
    notifyListeners();
  }

  Future<void> setImagePageTurn(String direction) async {
    _imagePageTurn = PageTurnDirection.normalize(direction);
    RustCoreService.kvSet(_kImagePageTurn, _imagePageTurn);
    notifyListeners();
  }

  Future<void> setImageTapDeadZone(double fraction) async {
    _imageTapDeadZone = fraction.clamp(0.0, 0.4);
    RustCoreService.kvSet(_kImageTapDeadZone, _imageTapDeadZone.toString());
    notifyListeners();
  }

  Future<void> setImageTapHorizDead(double fraction) async {
    _imageTapHorizDead = fraction.clamp(0.0, 0.3);
    RustCoreService.kvSet(_kImageTapHorizDead, _imageTapHorizDead.toString());
    notifyListeners();
  }

  Future<void> setImageTapCenterSize(double fraction) async {
    _imageTapCenterSize = fraction.clamp(0.1, 0.6);
    RustCoreService.kvSet(_kImageTapCenterSize, _imageTapCenterSize.toString());
    notifyListeners();
  }

  Future<void> setImagePrefetchCount(int count) async {
    _imagePrefetchCount = _clampImagePrefetch(count);
    RustCoreService.kvSet(_kImagePrefetch, _imagePrefetchCount.toString());
    notifyListeners();
  }

  Future<void> setImageScanSubdirs(bool enabled) async {
    _imageScanSubdirs = enabled;
    RustCoreService.kvSet(_kImageScanSubdirs, enabled.toString());
    notifyListeners();
  }

  Future<void> setImageScanMaxDepth(int value) async {
    _imageScanMaxDepth = WalkOptions.clampDepth(value);
    RustCoreService.kvSet(_kImageScanMaxDepth, _imageScanMaxDepth.toString());
    notifyListeners();
  }

  static int _clampImageSlideshowSeconds(int seconds) {
    if (seconds < minImageSlideshowSeconds) return minImageSlideshowSeconds;
    if (seconds > maxImageSlideshowSeconds) return maxImageSlideshowSeconds;
    return seconds;
  }

  static int _clampImagePrefetch(int count) {
    if (count < minImagePrefetchCount) return minImagePrefetchCount;
    if (count > maxImagePrefetchCount) return maxImagePrefetchCount;
    return count;
  }

  static String _normalizeImageFit(String? fit) =>
      fit == imageFitCover ? imageFitCover : imageFitContain;

  Future<void> setVideoBackgroundPlayback(bool enabled) async {
    _videoBackgroundPlayback = enabled;
    RustCoreService.kvSet(_kVideoBackgroundPlayback, enabled.toString());
    notifyListeners();
  }

  Future<void> setVideoPipEnabled(bool enabled) async {
    _videoPipEnabled = enabled;
    RustCoreService.kvSet(_kVideoPipEnabled, enabled.toString());
    notifyListeners();
  }

  Future<void> setVideoHardwareDecoding(bool enabled) async {
    _videoHardwareDecoding = enabled;
    RustCoreService.kvSet(_kVideoHardwareDecoding, enabled.toString());
    notifyListeners();
  }

  Future<void> setVideoBufferSizeMb(int mb) async {
    _videoBufferSizeMb = _clampBufferMb(mb);
    RustCoreService.kvSet(_kVideoBufferSizeMb, _videoBufferSizeMb.toString());
    notifyListeners();
  }

  Future<void> setVideoReadAheadSeconds(int seconds) async {
    _videoReadAheadSeconds = VideoReadAheadSettings.clampSeconds(seconds);
    RustCoreService.kvSet(
      _kVideoReadAheadSeconds,
      _videoReadAheadSeconds.toString(),
    );
    notifyListeners();
  }

  Future<void> setVideoLavfBufferKb(int kb) async {
    _videoLavfBufferKb = VideoLavfBufferSettings.clampKb(kb);
    RustCoreService.kvSet(_kVideoLavfBufferKb, _videoLavfBufferKb.toString());
    notifyListeners();
  }

  Future<void> setProxyDirectLinkVideoEnabled(bool enabled) async {
    _proxyDirectLinkVideoEnabled = enabled;
    RustCoreService.kvSet(_kProxyDirectLinkVideo, enabled.toString());
    notifyListeners();
  }

  /// Persist the proxy cache budget and resize the live Rust cache.
  Future<void> setProxyCacheMb(int mb) async {
    _proxyCacheMb = ProxyCacheSettings.clampMb(mb);
    RustCoreService.kvSet(_kProxyCacheMb, _proxyCacheMb.toString());
    applyProxyCacheBudget();
    notifyListeners();
  }

  /// Push the stored budget into the Rust proxy cache (idempotent).
  void applyProxyCacheBudget() {
    RustCoreService.proxyCacheSetBudget(
      ProxyCacheSettings.bytesFor(_proxyCacheMb),
    );
  }

  Future<void> setDownloadPartMaxAgeHours(int hours) async {
    _downloadPartMaxAgeHours = hours.clamp(1, 720);
    RustCoreService.kvSet(_kDownloadPartMaxAgeHours, _downloadPartMaxAgeHours.toString());
    notifyListeners();
  }

  Future<void> setDownloadPartMaxMb(int mb) async {
    _downloadPartMaxMb = mb.clamp(64, 1024 * 64);
    RustCoreService.kvSet(_kDownloadPartMaxMb, _downloadPartMaxMb.toString());
    notifyListeners();
  }

  static int _clampBufferMb(int mb) => VideoBufferSettings.clamp(mb);

  /// Persist the long-press speed boost rate (used while long-pressing video).
  Future<void> setVideoLongPressRate(double rate) async {
    _videoLongPressRate = _clampRate(rate);
    RustCoreService.kvSet(_kVideoLongPressRate, _videoLongPressRate.toString());
    notifyListeners();
  }

  /// Remember the user's last chosen video speed for the next session.
  Future<void> setVideoLastRate(double rate) async {
    _videoLastRate = _clampRate(rate);
    RustCoreService.kvSet(_kVideoLastRate, _videoLastRate.toString());
    // No notifyListeners: only the video screen reads this on open.
  }

  /// Ask before closing the video player (default off; the dialog only asks
  /// whether to confirm the close).
  Future<void> setVideoConfirmExit(bool enabled) async {
    _videoConfirmExit = enabled;
    RustCoreService.kvSet(_kVideoConfirmExit, enabled.toString());
    notifyListeners();
  }

  /// Where subtitles are drawn (inside the picture / below it / hidden).
  Future<void> setVideoSubtitlePosition(VideoSubtitlePosition position) async {
    _videoSubtitlePosition = position;
    RustCoreService.kvSet(_kVideoSubtitlePosition, position.storageKey);
    notifyListeners();
  }

  /// Distance (dp) between subtitles and the picture's lower edge.
  Future<void> setVideoSubtitleOffset(double dp) async {
    _videoSubtitleOffset = _clampSubtitleOffset(dp);
    RustCoreService.kvSet(_kVideoSubtitleOffset, _videoSubtitleOffset.toString());
    notifyListeners();
  }

  static double _clampSubtitleOffset(double dp) {
    if (dp.isNaN) return defaultVideoSubtitleOffset;
    if (dp < minVideoSubtitleOffset) return minVideoSubtitleOffset;
    if (dp > maxVideoSubtitleOffset) return maxVideoSubtitleOffset;
    return dp;
  }

  /// Subtitle font size (sp).
  Future<void> setVideoSubtitleFontSize(double sp) async {
    _videoSubtitleFontSize = _clampSubtitleFontSize(sp);
    RustCoreService.kvSet(_kVideoSubtitleFontSize, _videoSubtitleFontSize.toString());
    notifyListeners();
  }

  Future<void> setVideoAutoSubtitle(bool enabled) async {
    _videoAutoSubtitle = enabled;
    RustCoreService.kvSet(_kVideoAutoSubtitle, enabled.toString());
    notifyListeners();
  }

  Future<void> setVideoSubtitleSubdirEnabled(bool enabled) async {
    _videoSubtitleSubdirEnabled = enabled;
    RustCoreService.kvSet(_kVideoSubtitleSubdirEnabled, enabled.toString());
    notifyListeners();
  }

  /// Stores a single folder name. Invalid values (more than one segment) are
  /// ignored. Empty disables the subdirectory scan even if the switch is on.
  Future<bool> setVideoSubtitleSubdir(String raw) async {
    final next = sanitizeSubtitleSubdir(raw);
    if (next == null) return false;
    _videoSubtitleSubdir = next;
    RustCoreService.kvSet(_kVideoSubtitleSubdir, next);
    notifyListeners();
    return true;
  }

  static double _clampSubtitleFontSize(double sp) {
    if (sp.isNaN) return defaultVideoSubtitleFontSize;
    if (sp < minVideoSubtitleFontSize) return minVideoSubtitleFontSize;
    if (sp > maxVideoSubtitleFontSize) return maxVideoSubtitleFontSize;
    return sp;
  }

  /// Toggle download-queue system notifications.
  Future<void> setDownloadNotificationsEnabled(bool enabled) async {
    _downloadNotifications = enabled;
    RustCoreService.kvSet(_kDownloadNotifications, enabled.toString());
    notifyListeners();
  }

  /// Toggle the download dataSync foreground service. Default is on.
  Future<void> setDownloadKeepAliveEnabled(bool enabled) async {
    _downloadKeepAlive = enabled;
    RustCoreService.kvSet(_kDownloadKeepAlive, enabled.toString());
    notifyListeners();
  }

  Future<void> setDownloadNomediaEnabled(bool enabled) async {
    if (_downloadNomedia == enabled) {
      return;
    }
    _downloadNomedia = enabled;
    RustCoreService.kvSet(_kDownloadNomedia, enabled.toString());
    notifyListeners();
  }

  /// 开启自定义下载目录并存储 uri 与显示名
  Future<void> setCustomDownloadDir({
    required String uri,
    String? displayName,
  }) async {
    _useCustomDownloadDir = true;
    _customDownloadTreeUri = uri;
    _customDownloadDisplayName = displayName;
    RustCoreService.kvSet(_kUseCustomDownloadDir, true.toString());
    RustCoreService.kvSet(_kCustomDownloadTreeUri, uri);
    if (displayName != null && displayName.isNotEmpty) {
      RustCoreService.kvSet(_kCustomDownloadDisplayName, displayName);
    } else {
      RustCoreService.kvDelete(_kCustomDownloadDisplayName);
    }
    notifyListeners();
  }

  /// 关闭自定义下载目录并清空 uri/名称
  Future<void> clearCustomDownloadDir() async {
    _useCustomDownloadDir = false;
    _customDownloadTreeUri = null;
    _customDownloadDisplayName = null;
    RustCoreService.kvSet(_kUseCustomDownloadDir, false.toString());
    RustCoreService.kvDelete(_kCustomDownloadTreeUri);
    RustCoreService.kvDelete(_kCustomDownloadDisplayName);
    notifyListeners();
  }

  /// Persist the in-app message duration.
  Future<void> setSnackMode(SnackDuration mode) async {
    _snackMode = mode;
    RustCoreService.kvSet(_kSnackDuration, mode.storageKey);
    notifyListeners();
  }

  /// Point every sync feature at one 网盘; empty/null means「跟随当前选中」.
  Future<void> setSyncAccountId(String? accountId) async {
    _syncAccountId = (accountId == null || accountId.isEmpty)
        ? null
        : accountId;
    RustCoreService.kvSet(_kSyncAccountId, _syncAccountId ?? '');
    notifyListeners();
  }

  Future<void> setShareTagRenameEnabled(bool enabled) async {
    _shareTagRenameEnabled = enabled;
    RustCoreService.kvSet(_kShareTagRenameEnabled, enabled.toString());
    notifyListeners();
  }

  Future<void> setShareTagRenamePattern(String pattern) async {
    final trimmed = pattern.trim();
    _shareTagRenamePattern = trimmed.isEmpty
        ? defaultShareTagRenamePattern
        : trimmed;
    RustCoreService.kvSet(_kShareTagRenamePattern, _shareTagRenamePattern);
    notifyListeners();
  }

  /// 远端总路径：凭证、歌单、音乐库与备份共同的云端根。
  Future<void> setSyncRemoteRoot(String path) async {
    var value = path.trim();
    if (value.isEmpty) value = defaultSyncRemoteRoot;
    if (!value.startsWith('/')) value = '/$value';
    if (!value.endsWith('/')) value = '$value/';
    _syncRemoteRoot = value;
    RustCoreService.kvSet(_kSyncRemoteRoot, _syncRemoteRoot);
    notifyListeners();
  }

  Future<void> setSyncEncryptPassword(bool enabled) async {
    _syncEncryptPassword = enabled;
    RustCoreService.kvSet(_kSyncEncryptPassword, enabled.toString());
    notifyListeners();
  }

  /// The **user-chosen** key used to encrypt WebDAV passwords before they leave
  /// the device (credential vault on the cloud, backup archives, local exports).
  ///
  /// This must never be derived from anything else in the app: it used to be the
  /// destination account's own WebDAV password, which meant changing that
  /// password (or picking another destination disk) silently made every
  /// previously synced password undecryptable.
  ///
  /// Kept on this device only — deliberately **not** part of
  /// [exportForBackup], because exporting the key next to the ciphertext would
  /// defeat the point. A device that does not know it restores accounts with
  /// empty passwords.
  String get vaultPassphrase => _vaultPassphrase;

  /// Stable id of this install (tie-breaker for identical `rev` values).
  String get deviceId => _deviceId;


  /// Whether a unified decryption key is configured.
  bool get hasVaultPassphrase => _vaultPassphrase.isNotEmpty;

  Future<void> setVaultPassphrase(String value) async {
    if (_vaultPassphrase == value) return;
    _vaultPassphrase = value;
    try {
      if (value.isEmpty) {
        await _secure.delete(key: _kVaultPassphrase);
      } else {
        await _secure.write(key: _kVaultPassphrase, value: value);
      }
    } catch (e) {
      debugPrint('SettingsService: vault passphrase write failed: $e');
    }
    notifyListeners();
  }

  /// Clamp a playback rate into the supported 0.5×–3.0× window.
  static double clampVideoRate(double rate) => _clampRate(rate);

  static double _clampRate(double rate) {
    if (rate.isNaN) return 1.0;
    if (rate < minVideoRate) return minVideoRate;
    if (rate > maxVideoRate) return maxVideoRate;
    return rate;
  }

  Map<String, dynamic> exportForBackup() => {
    'cache_retention': _retention.storageKey,
    'music_cache_max_mb': _musicCacheMaxMb,
    'cache_custom_retention_hours': _customRetentionHours,
    'library_sort_mode': _librarySort.storageKey,
    'folder_view_mode': folderViewModeFor(null).storageKey,
    'folder_view_modes': {
      for (final e in _folderViewModes.entries) e.key: e.value.storageKey,
    },
    'manga_cache_max_mb': _mangaCacheMaxMb,
    'manga_cache_retention': _mangaRetention.storageKey,
    'manga_cache_custom_retention_hours': _mangaCustomRetentionHours,
    'manga_read_mode': _mangaReadMode.storageKey,
    'manga_view_modes': {
      for (final e in _mangaViewModes.entries) e.key: e.value.storageKey,
    },
    'music_view_modes': {
      for (final e in _musicViewModes.entries) e.key: e.value.storageKey,
    },
    'playlist_sync_enabled': _playlistSyncEnabled,
    'cover_thumb_size': _coverThumbSize,
    'file_type_config': _fileTypes.toJson(),
    'file_action_config': _fileActions.toJson(),
    // 兼容字段：旧版本恢复到本机时仍能读懂，判定一律走 file_action_config。
    'music_tap_action': _musicTapAction.storageKey,
    'video_tap_action': _videoTapAction.storageKey,
    'home_tab_index': _homeTab,
    'network_remember_last_path': _networkRememberLastPath,
    // network_last_path intentionally omitted — session-only, not backup state.
    'video_left_double_tap': _videoLeftDoubleTap.storageKey,
    'video_right_double_tap': _videoRightDoubleTap.storageKey,
    'video_long_press': _videoLongPress.storageKey,
    'video_background_playback': _videoBackgroundPlayback,
    'music_stream_play_mode': _musicStreamPlayMode.storageKey,
    'music_default_stream': _musicDefaultStream,
    'audio_streaming_enabled': _audioStreamingEnabled,
    'audio_scan_subdirs': _audioScanSubdirs,
    'audio_playlist_max_depth': _audioPlaylistMaxDepth,
    'audio_stream_sidecar_cover': _audioStreamSidecarCover,
    'audio_stream_sidecar_names': _audioStreamSidecarNames,
    'audio_stream_prefetch_backward': _audioStreamPrefetchBackward,
    'audio_stream_prefetch_forward': _audioStreamPrefetchForward,
    'video_scan_subdirs': _videoScanSubdirs,
    'video_playlist_max_depth': _videoPlaylistMaxDepth,
    'media_scan_recursive': _mediaScanRecursive,
    'media_scan_max_depth': _mediaScanMaxDepth,
    'manga_scan_subdirs': _mangaScanSubdirs,
    'manga_scan_max_depth': _mangaScanMaxDepth,
    'manga_create_subdirs': _mangaCreateSubdirs,
    'manga_create_max_depth': _mangaCreateMaxDepth,
    'manga_cover_thumb_size': _mangaCoverThumbSize,
    'music_library_auto_backfill': _musicLibraryAutoBackfill,
    'queue_add_to_end': _queueAddToEnd,
    'music_library_backfill_bind_roots': _musicLibraryBackfillBindRoots,
    'music_library_backfill_roots': [
      for (final r in _musicLibraryBackfillRoots) r.toJson(),
    ],
    'image_slideshow_enabled': _imageSlideshowEnabled,
    'image_slideshow_interval_seconds': _imageSlideshowIntervalSeconds,
    'image_slideshow_loop': _imageSlideshowLoop,
    'image_fit': _imageFit,
    'image_page_turn': _imagePageTurn,
    'image_tap_dead_zone': _imageTapDeadZone,
    'image_tap_horiz_dead': _imageTapHorizDead,
    'image_tap_center_size': _imageTapCenterSize,
    'image_prefetch_count': _imagePrefetchCount,
    'image_scan_subdirs': _imageScanSubdirs,
    'image_scan_max_depth': _imageScanMaxDepth,
    'video_pip_enabled': _videoPipEnabled,
    'video_hardware_decoding': _videoHardwareDecoding,
    'video_buffer_size_mb': _videoBufferSizeMb,
    'video_readahead_seconds': _videoReadAheadSeconds,
    'video_lavf_buffer_kb': _videoLavfBufferKb,
    'proxy_cache_mb': _proxyCacheMb,
    'proxy_direct_link_video': _proxyDirectLinkVideoEnabled,
    'download_part_max_age_hours': _downloadPartMaxAgeHours,
    'download_part_max_mb': _downloadPartMaxMb,
    'video_long_press_rate': _videoLongPressRate,
    'video_last_rate': _videoLastRate,
    'video_confirm_exit': _videoConfirmExit,
    'video_subtitle_position': _videoSubtitlePosition.storageKey,
    'video_subtitle_offset': _videoSubtitleOffset,
    'video_subtitle_font_size': _videoSubtitleFontSize,
    'video_auto_subtitle': _videoAutoSubtitle,
    'video_subtitle_subdir_enabled': _videoSubtitleSubdirEnabled,
    'video_subtitle_subdir': _videoSubtitleSubdir,
    'share_tag_rename_enabled': _shareTagRenameEnabled,
    'share_tag_rename_pattern': _shareTagRenamePattern,
    'library_rebuild_hint_fragments': _libraryRebuildHintFragments,
    'sync_interval': _syncInterval.storageKey,
    'sync_remote_root': _syncRemoteRoot,
    'sync_encrypt_password': _syncEncryptPassword,
    'theme_mode': _appThemeMode.storageKey,
    'theme_seed_argb': _themeSeedArgb,
    'app_locale': _appLocale.storageKey,
    'snack_duration': _snackMode.storageKey,
    'download_notifications': _downloadNotifications,
    'download_keep_alive': _downloadKeepAlive,
    'download_nomedia': _downloadNomedia,
    // custom_download_* keys intentionally omitted — 本机，不进备份
  };

  Future<Map<String, dynamic>> exportForBackupAsync() async =>
      exportForBackup();

  Future<void> importFromBackup(Map<String, dynamic> json) async {
    if (json['music_cache_max_mb'] is num) {
      await setMusicCacheMaxMb((json['music_cache_max_mb'] as num).toInt());
    }
    if (json['manga_cache_max_mb'] is num) {
      await setMangaCacheMaxMb((json['manga_cache_max_mb'] as num).toInt());
    }
    if (json['cache_retention'] != null) {
      await setRetention(
        CacheRetentionX.fromStorageKey(json['cache_retention'] as String?),
      );
    }
    if (json['cache_custom_retention_hours'] is int) {
      await setCustomRetentionDuration(
        Duration(hours: json['cache_custom_retention_hours'] as int),
      );
    }
    if (json['manga_cache_retention'] != null) {
      await setMangaRetention(
        CacheRetentionX.fromStorageKey(json['manga_cache_retention'] as String?),
      );
    }
    if (json['manga_cache_custom_retention_hours'] is int) {
      await setMangaCustomRetentionDuration(
        Duration(hours: json['manga_cache_custom_retention_hours'] as int),
      );
    }
    if (json['manga_read_mode'] != null) {
      await setMangaReadMode(
        MangaReadModeX.fromStorageKey(json['manga_read_mode'] as String?),
      );
    }
    if (json['library_sort_mode'] != null) {
      await setLibrarySort(
        LibrarySortModeX.fromStorageKey(json['library_sort_mode'] as String?),
      );
    }
    if (json['folder_view_modes'] is Map) {
      final map = json['folder_view_modes'] as Map;
      for (final e in map.entries) {
        final k = e.key?.toString();
        if (k == null || k.isEmpty) continue;
        await setFolderViewMode(
          FolderViewModeX.fromStorageKey(e.value?.toString()),
          folderId: k == 'root' ? null : k,
        );
      }
    } else if (json['folder_view_mode'] is String) {
      await setFolderViewMode(
        FolderViewModeX.fromStorageKey(json['folder_view_mode'] as String?),
      );
    }
    if (json['manga_view_modes'] is Map) {
      final map = json['manga_view_modes'] as Map;
      for (final e in map.entries) {
        final k = e.key?.toString();
        if (k == null || k.isEmpty) continue;
        await setMangaViewMode(
          k,
          FolderViewModeX.fromStorageKey(e.value?.toString()),
        );
      }
    }
    if (json['music_view_modes'] is Map) {
      final map = json['music_view_modes'] as Map;
      for (final e in map.entries) {
        final k = e.key?.toString();
        if (k == null || k.isEmpty) continue;
        await setMusicViewMode(
          k,
          FolderViewModeX.fromStorageKey(e.value?.toString()),
        );
      }
    }
    if (json['playlist_sync_enabled'] is bool) {
      await setPlaylistSyncEnabled(json['playlist_sync_enabled'] as bool);
    }
    if (json['cover_thumb_size'] is int) {
      await setCoverThumbSize(json['cover_thumb_size'] as int);
    }
    if (json['file_type_config'] is Map) {
      await setFileTypes(
        FileTypeConfig.fromJson(
          Map<String, dynamic>.from(json['file_type_config'] as Map),
        ),
      );
    }
    if (json['file_action_config'] is Map) {
      final parsed = FileActionConfig.fromJson(
        Map<String, dynamic>.from(json['file_action_config'] as Map),
        allowMusicStreaming: true,
      );
      if (parsed != null) await setFileActions(parsed);
    } else if (json['music_tap_action'] != null ||
        json['video_tap_action'] != null) {
      await setFileActions(
        FileActionConfig(
          allowMusicStreaming: true,
          actions: {
            FileCategory.music: FileAction.cacheMusic,
            FileCategory.video:
                VideoTapActionX.fromStorageKey(
                      json['video_tap_action'] as String?,
                    ) ==
                    VideoTapAction.download
                ? FileAction.download
                : FileAction.stream,
            FileCategory.cue: FileAction.readCue,
            FileCategory.image: FileAction.viewImage,
            FileCategory.comic: FileAction.addToMangaLibrary,
            FileCategory.other: FileAction.download,
          },
        ),
      );
    }
    if (json['music_tap_action'] != null) {
      await setMusicTapAction(
        MusicTapActionX.fromStorageKey(json['music_tap_action'] as String?),
      );
    }
    if (json['video_tap_action'] != null) {
      await setVideoTapAction(
        VideoTapActionX.fromStorageKey(json['video_tap_action'] as String?),
      );
    }
    if (json['home_tab_index'] is int) {
      await setHomeTab(json['home_tab_index'] as int);
    }
    if (json['network_remember_last_path'] is bool) {
      await setNetworkRememberLastPath(
        json['network_remember_last_path'] as bool,
      );
    }
    // Ignore legacy backup field network_last_path — path is session-only.
    if (json['video_left_double_tap'] != null) {
      await setVideoLeftDoubleTap(
        VideoGestureActionX.fromStorageKey(
          json['video_left_double_tap'] as String?,
        ),
      );
    }
    if (json['video_right_double_tap'] != null) {
      await setVideoRightDoubleTap(
        VideoGestureActionX.fromStorageKey(
          json['video_right_double_tap'] as String?,
        ),
      );
    }
    if (json['video_long_press'] != null) {
      await setVideoLongPress(
        VideoGestureActionX.fromStorageKey(json['video_long_press'] as String?),
      );
    }
    if (json['music_stream_play_mode'] is String) {
      await setMusicStreamPlayMode(
        MusicStreamPlayModeX.fromStorageKey(
          json['music_stream_play_mode'] as String?,
        ),
      );
    }
    if (json['music_default_stream'] is bool) {
      await setMusicDefaultStream(json['music_default_stream'] as bool);
    }
    if (json['audio_streaming_enabled'] is bool) {
      await setAudioStreamingEnabled(json['audio_streaming_enabled'] as bool);
    }
    if (json['audio_scan_subdirs'] is bool) {
      await setAudioScanSubdirs(json['audio_scan_subdirs'] as bool);
    }
    if (json['audio_playlist_max_depth'] is num) {
      await setAudioPlaylistMaxDepth(
        (json['audio_playlist_max_depth'] as num).toInt(),
      );
    }
    if (json['audio_stream_sidecar_cover'] is bool) {
      await setAudioStreamSidecarCover(
        json['audio_stream_sidecar_cover'] as bool,
      );
    }
    if (json['audio_stream_sidecar_names'] is String) {
      await setAudioStreamSidecarNames(
        json['audio_stream_sidecar_names'] as String,
      );
    }
    if (json['audio_stream_prefetch_backward'] is num) {
      await setAudioStreamPrefetchBackward(
        (json['audio_stream_prefetch_backward'] as num).toInt(),
      );
    }
    if (json['audio_stream_prefetch_forward'] is num) {
      await setAudioStreamPrefetchForward(
        (json['audio_stream_prefetch_forward'] as num).toInt(),
      );
    }
    if (json['video_scan_subdirs'] is bool) {
      await setVideoScanSubdirs(json['video_scan_subdirs'] as bool);
    }
    if (json['video_playlist_max_depth'] is num) {
      await setVideoPlaylistMaxDepth(
        (json['video_playlist_max_depth'] as num).toInt(),
      );
    }
    if (json['media_scan_recursive'] is bool) {
      await setMediaScanRecursive(json['media_scan_recursive'] as bool);
    }
    if (json['manga_scan_subdirs'] is bool) {
      await setMangaScanSubdirs(json['manga_scan_subdirs'] as bool);
    }
    if (json['manga_scan_max_depth'] is int) {
      await setMangaScanMaxDepth(json['manga_scan_max_depth'] as int);
    }
    if (json['manga_create_subdirs'] is bool) {
      await setMangaCreateSubdirs(json['manga_create_subdirs'] as bool);
    }
    if (json['manga_create_max_depth'] is int) {
      await setMangaCreateMaxDepth(json['manga_create_max_depth'] as int);
    }
    if (json['manga_cover_thumb_size'] is int) {
      await setMangaCoverThumbSize(json['manga_cover_thumb_size'] as int);
    }
    if (json['media_scan_max_depth'] is num) {
      await setMediaScanMaxDepth((json['media_scan_max_depth'] as num).toInt());
    }
    if (json['music_library_auto_backfill'] is bool) {
      await setMusicLibraryAutoBackfill(
        json['music_library_auto_backfill'] as bool,
      );
    }
    if (json['queue_add_to_end'] is bool) {
      await setQueueAddToEnd(json['queue_add_to_end'] as bool);
    }
    // Legacy on-play / on-open keys ignored (always play-scrape in auto mode).
    if (json['music_library_backfill_bind_roots'] is bool) {
      await setMusicLibraryBackfillBindRoots(
        json['music_library_backfill_bind_roots'] as bool,
      );
    }
    if (json['music_library_backfill_roots'] is List) {
      final roots = <MusicLibraryBackfillRoot>[];
      for (final item in json['music_library_backfill_roots'] as List) {
        if (item is! Map) continue;
        roots.add(
          MusicLibraryBackfillRoot.fromJson(Map<String, dynamic>.from(item)),
        );
      }
      await setMusicLibraryBackfillRoots(roots);
    }
    if (json['image_slideshow_enabled'] is bool) {
      await setImageSlideshowEnabled(json['image_slideshow_enabled'] as bool);
    }
    if (json['image_slideshow_interval_seconds'] is num) {
      await setImageSlideshowIntervalSeconds(
        (json['image_slideshow_interval_seconds'] as num).toInt(),
      );
    }
    if (json['image_slideshow_loop'] is bool) {
      await setImageSlideshowLoop(json['image_slideshow_loop'] as bool);
    }
    if (json['image_fit'] is String) {
      await setImageFit(json['image_fit'] as String);
    }
    if (json['image_page_turn'] is String) {
      await setImagePageTurn(json['image_page_turn'] as String);
    }
    if (json['image_tap_dead_zone'] is num) {
      await setImageTapDeadZone((json['image_tap_dead_zone'] as num).toDouble());
    }
    if (json['image_tap_horiz_dead'] is num) {
      await setImageTapHorizDead((json['image_tap_horiz_dead'] as num).toDouble());
    }
    if (json['image_tap_center_size'] is num) {
      await setImageTapCenterSize((json['image_tap_center_size'] as num).toDouble());
    }
    if (json['image_prefetch_count'] is num) {
      await setImagePrefetchCount(
        (json['image_prefetch_count'] as num).toInt(),
      );
    }
    if (json['image_scan_subdirs'] is bool) {
      await setImageScanSubdirs(json['image_scan_subdirs'] as bool);
    }
    if (json['image_scan_max_depth'] is num) {
      await setImageScanMaxDepth((json['image_scan_max_depth'] as num).toInt());
    }
    if (json['video_background_playback'] is bool) {
      await setVideoBackgroundPlayback(
        json['video_background_playback'] as bool,
      );
    }
    if (json['video_pip_enabled'] is bool) {
      await setVideoPipEnabled(json['video_pip_enabled'] as bool);
    }
    if (json['video_hardware_decoding'] is bool) {
      await setVideoHardwareDecoding(json['video_hardware_decoding'] as bool);
    }
    if (json['video_buffer_size_mb'] is int) {
      await setVideoBufferSizeMb(json['video_buffer_size_mb'] as int);
    }
    if (json['video_readahead_seconds'] is int) {
      await setVideoReadAheadSeconds(json['video_readahead_seconds'] as int);
    }
    if (json['video_lavf_buffer_kb'] is int) {
      await setVideoLavfBufferKb(json['video_lavf_buffer_kb'] as int);
    }
    if (json['proxy_cache_mb'] is int) {
      await setProxyCacheMb(json['proxy_cache_mb'] as int);
    }
    if (json['proxy_direct_link_video'] is bool) {
      await setProxyDirectLinkVideoEnabled(
        json['proxy_direct_link_video'] as bool,
      );
    }
    if (json['download_part_max_age_hours'] is int) {
      await setDownloadPartMaxAgeHours(json['download_part_max_age_hours'] as int);
    }
    if (json['download_part_max_mb'] is int) {
      await setDownloadPartMaxMb(json['download_part_max_mb'] as int);
    }
    if (json['video_long_press_rate'] is num) {
      await setVideoLongPressRate(
        (json['video_long_press_rate'] as num).toDouble(),
      );
    }
    if (json['video_last_rate'] is num) {
      await setVideoLastRate((json['video_last_rate'] as num).toDouble());
    }
    if (json['video_confirm_exit'] is bool) {
      await setVideoConfirmExit(json['video_confirm_exit'] as bool);
    }
    if (json['video_subtitle_position'] != null) {
      await setVideoSubtitlePosition(
        VideoSubtitlePositionX.fromStorageKey(
          json['video_subtitle_position'] as String?,
        ),
      );
    }
    if (json['video_subtitle_offset'] is num) {
      await setVideoSubtitleOffset(
        (json['video_subtitle_offset'] as num).toDouble(),
      );
    }
    if (json['video_subtitle_font_size'] is num) {
      await setVideoSubtitleFontSize(
        (json['video_subtitle_font_size'] as num).toDouble(),
      );
    }
    if (json['video_auto_subtitle'] is bool) {
      await setVideoAutoSubtitle(json['video_auto_subtitle'] as bool);
    }
    if (json['video_subtitle_subdir_enabled'] is bool) {
      await setVideoSubtitleSubdirEnabled(
        json['video_subtitle_subdir_enabled'] as bool,
      );
    }
    if (json['video_subtitle_subdir'] is String) {
      await setVideoSubtitleSubdir(json['video_subtitle_subdir'] as String);
    }
    if (json['share_tag_rename_enabled'] is bool) {
      await setShareTagRenameEnabled(json['share_tag_rename_enabled'] as bool);
    }
    if (json['share_tag_rename_pattern'] is String) {
      await setShareTagRenamePattern(
        json['share_tag_rename_pattern'] as String,
      );
    }
    if (json['sync_interval'] is String) {
      await setSyncInterval(
        SyncIntervalX.fromStorageKey(json['sync_interval'] as String),
      );
    }
    if (json['library_rebuild_hint_fragments'] is num) {
      await setLibraryRebuildHintFragments(
        (json['library_rebuild_hint_fragments'] as num).toInt(),
      );
    }
    if (json['sync_remote_root'] is String) {
      await setSyncRemoteRoot(json['sync_remote_root'] as String);
    }
    if (json['sync_encrypt_password'] is bool) {
      await setSyncEncryptPassword(json['sync_encrypt_password'] as bool);
    }
    if (json['theme_mode'] is String) {
      await setAppThemeMode(
        AppThemeModeX.fromStorageKey(json['theme_mode'] as String?),
      );
    }
    if (json['theme_seed_argb'] is int) {
      await setThemeSeed(Color(json['theme_seed_argb'] as int));
    }
    if (json['app_locale'] is String) {
      await setAppLocale(
        AppLocalePreferenceX.fromStorageKey(json['app_locale'] as String?),
      );
    }
    if (json['download_notifications'] is bool) {
      await setDownloadNotificationsEnabled(
        json['download_notifications'] as bool,
      );
    }
    if (json['download_keep_alive'] is bool) {
      await setDownloadKeepAliveEnabled(json['download_keep_alive'] as bool);
    }
    if (json['download_nomedia'] is bool) {
      await setDownloadNomediaEnabled(json['download_nomedia'] as bool);
    }
    if (json['snack_duration'] != null) {
      await setSnackMode(
        SnackDurationX.fromStorageKey(json['snack_duration'] as String?),
      );
    }
    // 忽略备份中的 custom_download_* 键（即使存在也不导入）
  }

  static int _clampCustomHours(int hours) {
    if (hours < minCustomRetentionHours) return minCustomRetentionHours;
    if (hours > maxCustomRetentionHours) return maxCustomRetentionHours;
    return hours;
  }
}
