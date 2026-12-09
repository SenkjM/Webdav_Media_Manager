// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Webdav Media Manager';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Follow system';

  @override
  String get languageSimplifiedChinese => 'Simplified Chinese';

  @override
  String get languageTraditionalChinese => 'Traditional Chinese';

  @override
  String get languageEnglish => 'English';

  @override
  String get webdavServer => 'WebDAV server';

  @override
  String get download => 'Downloads';

  @override
  String get homeAndNavigation => 'Library home and navigation';

  @override
  String get videoPlayback => 'Video playback';

  @override
  String get fileTypes => 'File types';

  @override
  String get mediaNotifications => 'Media notifications';

  @override
  String get languageSettingSubtitle =>
      'Choose the app language; your choice is kept after restart';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeModeSubtitle => 'Light, dark, or follow the system';

  @override
  String get themeModeSystem => 'Follow system';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get themeSeed => 'Theme color';

  @override
  String get themeSeedSubtitle =>
      'Light and dark are both generated from this one color';

  @override
  String get themeSeedReset => 'Reset';

  @override
  String get themeSeedHue => 'Hue';

  @override
  String get themeSeedSaturation => 'Saturation';

  @override
  String get themeSeedValue => 'Brightness';

  @override
  String get library => 'Music library';

  @override
  String get playlists => 'Playlists';

  @override
  String get networkLibrary => 'File source';

  @override
  String get downloadQueue => 'Task queue';

  @override
  String get aboutAgpl => 'About / AGPL';

  @override
  String get exitApp => 'Exit app';

  @override
  String get cancel => 'Cancel';

  @override
  String get exit => 'Exit';

  @override
  String get cacheOneDay => '1 day';

  @override
  String get cacheOneWeek => '1 week';

  @override
  String get cacheCustom => 'Custom';

  @override
  String get cacheNever => 'Never';

  @override
  String get snackShort => 'Short';

  @override
  String get snackNormal => 'Default';

  @override
  String get snackLong => 'Long';

  @override
  String get snackUntilDismissed => 'Dismiss manually';

  @override
  String get snackOff => 'Off';

  @override
  String get syncOff => 'Off (manual only)';

  @override
  String get syncEvery15m => 'Every 15 minutes';

  @override
  String get syncEvery30m => 'Every 30 minutes';

  @override
  String get syncHourly => 'Every hour';

  @override
  String get syncEvery6h => 'Every 6 hours';

  @override
  String get syncDaily => 'Every 24 hours';

  @override
  String get actionCacheMusic => 'Cache music';

  @override
  String get actionDownload => 'Download';

  @override
  String get actionStream => 'Stream';

  @override
  String get actionReadCue => 'Read CUE';

  @override
  String get actionStreamMusic => 'Stream music';

  @override
  String get actionShortCache => 'Cache';

  @override
  String get actionShortDownload => 'Download';

  @override
  String get actionShortStream => 'Play';

  @override
  String get actionShortCue => 'CUE';

  @override
  String get actionShortStreamMusic => 'Stream';

  @override
  String get targetCache => 'App cache';

  @override
  String get targetGallery => 'System gallery';

  @override
  String get targetDownloads => 'System Downloads';

  @override
  String get musicModeSingle => 'Repeat one';

  @override
  String get musicModeSequential => 'Play in order';

  @override
  String get musicModeLoop => 'Repeat all';

  @override
  String get playbackMode => 'Playback mode';

  @override
  String unboundSource(Object sourceName) {
    return 'Unbound source “$sourceName”';
  }

  @override
  String get uncategorized => 'Uncategorized';

  @override
  String get unnamedPlaylist => 'Unnamed playlist';

  @override
  String get defaultServer => 'Default server';

  @override
  String get accountsTitle => 'Source management';

  @override
  String get noAccounts => 'No accounts yet. Tap the add button to create one.';

  @override
  String get setCurrent => 'Set as current';

  @override
  String get edit => 'Edit';

  @override
  String get testConnection => 'Test connection';

  @override
  String get delete => 'Delete';

  @override
  String get connectionSuccess => 'Connection succeeded';

  @override
  String get connectionFailed => 'Connection failed';

  @override
  String get deleteServer => 'Delete server';

  @override
  String confirmDeleteServer(Object name) {
    return 'Delete “$name”? Its music and manga entries can move to another source, be deleted, or stay unbound (adding the same name restores them).';
  }

  @override
  String get audioStreamingTitle => 'Audio streaming';

  @override
  String get streamPlayback => 'Stream playback';

  @override
  String get streamPlaybackHint =>
      'Stream uses temporary prefetch; local cache is preferred when present.';

  @override
  String get streamMusic => 'Stream music';

  @override
  String get streamMusicHint =>
      'When enabled, music files can use the Stream music action. When disabled, that action falls back to the default.';

  @override
  String get scanList => 'Queue scanning';

  @override
  String get scanListHint =>
      'Choose which files appear in the previous/next list for streaming playback.';

  @override
  String get scanSubdirectories => 'Search subdirectories';

  @override
  String get scanSubdirectoriesHint =>
      'When on, playlists opened from the network library include subfolders (see depth below); when off, only the current folder. Independent from video playlist and scrape settings.';

  @override
  String get streamSidecarCover => 'Same-directory cover';

  @override
  String get streamSidecarCoverHint =>
      'Match a cover image in the same folder by file name. Off by default. A miss still shows the placeholder.';

  @override
  String get streamSidecarNames => 'Cover file names';

  @override
  String get streamSidecarNamesHint =>
      'Separate names with commas or spaces. The audio file name without its extension is always tried as well. Only jpg, jpeg, png, and webp are considered. When several files share a name and differ only by extension, jpg is preferred. Slashes are removed, so names cannot select a subdirectory.';

  @override
  String get streamPrefetchBackward => 'Prefetch behind';

  @override
  String get streamPrefetchForward => 'Prefetch ahead';

  @override
  String get streamPrefetchHint =>
      'How many tracks before/after. Stream play uses a temporary prefetch; cache play uses the same window for background caching. 0 disables that direction.';

  @override
  String get downloadPending => 'Waiting';

  @override
  String get downloadActive => 'Syncing';

  @override
  String get downloadCompleted => 'Completed';

  @override
  String get downloadFailed => 'Failed';

  @override
  String get downloadCancelled => 'Cancelled';

  @override
  String get downloadAll => 'Retry failed and cancelled';

  @override
  String get wakeWaiting => 'Wake waiting tasks';

  @override
  String get cancelAll => 'Cancel all';

  @override
  String get clearCompleted => 'Clear completed';

  @override
  String get more => 'More';

  @override
  String get noDownloadTasks => 'No tasks';

  @override
  String get queueCleared => 'Task queue cleared';

  @override
  String get clearAllQueue => 'Clear all queue entries';

  @override
  String get cueAlbum => 'CUE';

  @override
  String songCount(Object count) {
    return '$count';
  }

  @override
  String get inProgress => 'In progress';

  @override
  String retrying(Object current, Object max) {
    return 'Retrying ($current/$max)';
  }

  @override
  String get retry => 'Retry';

  @override
  String get clearQueueConfirm => 'Clear queue?';

  @override
  String clearQueueDetails(Object count, Object runningText) {
    return 'This removes $count queue entries$runningText; downloaded files are kept.';
  }

  @override
  String runningDownloads(Object count) {
    return ' and cancels $count active syncs';
  }

  @override
  String get clearAll => 'Clear all';

  @override
  String get accountAddServer => 'Add server';

  @override
  String get accountEditServer => 'Edit server';

  @override
  String get accountName => 'Name';

  @override
  String get accountNameHint =>
      'The library binds by this name; it must be unique. Renaming is equivalent to changing the drive.';

  @override
  String get accountNameTaken => 'This name is already in use. Choose another.';

  @override
  String get accountNameCleanupTitle => 'Resolve duplicate names';

  @override
  String get accountNameCleanupHeading => 'Duplicate account names';

  @override
  String get accountNameCleanupBody =>
      'Delete the extra accounts that share a name so each name has only one account. You can continue after that.';

  @override
  String accountNameCleanupGroup(String name) {
    return 'Several accounts named “$name”';
  }

  @override
  String get accountNameCleanupActive => 'Currently in use';

  @override
  String get accountNameCleanupDeleteTitle => 'Delete this account?';

  @override
  String accountNameCleanupDeleteContent(String name) {
    return 'Deletes “$name” and its local credentials. Library rows bound to this name become unbound until you add an account with the same name.';
  }

  @override
  String get accountNameCleanupDetailTitle => 'Account details';

  @override
  String get accountNameCleanupId => 'ID';

  @override
  String get accountNameCleanupShowPassword => 'Show password';

  @override
  String get accountNameCleanupHidePassword => 'Hide password';

  @override
  String get accountNameCleanupNoPassword => '(no password saved)';

  @override
  String get accountType => 'Type';

  @override
  String get accountRemotePath => 'Remote path';

  @override
  String get accountRemotePathHint =>
      'Browse root, default / (empty also means /)';

  @override
  String get accountServerUrl => 'Server URL';

  @override
  String get accountUsername => 'Username';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordKeep => 'Password (leave empty to keep unchanged)';

  @override
  String get accountPermissions => 'Permissions';

  @override
  String get permissionRead => 'Read';

  @override
  String get permissionWrite => 'Write';

  @override
  String get permissionCreateFolder => 'Create folders';

  @override
  String get permissionMove => 'Move';

  @override
  String get permissionCopy => 'Copy';

  @override
  String get permissionDelete => 'Delete';

  @override
  String get accountFillName => 'Enter a name';

  @override
  String accountUnknownProvider(Object providerType) {
    return 'Unknown drive type: $providerType';
  }

  @override
  String accountFillField(Object label) {
    return 'Enter $label';
  }

  @override
  String accountSelectField(Object label) {
    return 'Select $label';
  }

  @override
  String accountValidationFailed(Object error) {
    return 'Verification failed: $error';
  }

  @override
  String get accountSave => 'Save';

  @override
  String accountAdded(Object name) {
    return 'Added ($name)';
  }

  @override
  String get accountDuplicateTitle => 'Name already in use';

  @override
  String accountDuplicateContent(Object name, Object url) {
    return 'A drive named “$name” already exists:\n$url\n\nThe same name is treated as the same source.';
  }

  @override
  String get accountChangeName => 'Choose another name';

  @override
  String get accountKeepName => 'Use anyway';

  @override
  String get accountRenameTitle => 'Renaming changes the drive';

  @override
  String accountRenameContent(Object name) {
    return 'Music and manga library entries of \"$name\" are bound by name. Move them to the new name, or delete them.\nKeep the name unchanged when only changing the address.';
  }

  @override
  String get accountConfirmChange => 'Confirm change';

  @override
  String get accountBindingHint =>
      'Tracks bind by name + path; renaming is equivalent to changing the drive.';

  @override
  String get manageAccounts => 'Manage server accounts';

  @override
  String get manageAccountsSubtitle => 'Add / edit / delete WebDAV servers';

  @override
  String get downloadQueueSettings => 'Task queue';

  @override
  String get downloadQueueSettingsSubtitle =>
      'Set retention and cleanup for resumable-download temporary files';

  @override
  String get customHome => 'Custom home';

  @override
  String get customHomeSubtitle => 'Return to this home from other screens';

  @override
  String get rememberNetworkPath => 'Remember last network library path';

  @override
  String get rememberNetworkPathSubtitle =>
      'Restore the last browsed directory within the same app run (not across cold starts)';

  @override
  String get videoSettings => 'Video playback settings';

  @override
  String get videoSettingsSubtitle =>
      'Streaming / gestures / background playback / picture-in-picture';

  @override
  String get audioSettings => 'Audio streaming settings';

  @override
  String get audioSettingsSubtitle =>
      'Streaming toggle / search subdirectories';

  @override
  String get fileExtensionSettings => 'File extension management';

  @override
  String get fileExtensionSettingsSubtitle =>
      'Music / video / image / CUE extensions and default actions';

  @override
  String get refreshLibraryTags => 'Update music library tags';

  @override
  String get refreshLibraryTagsSubtitle =>
      'Read tags from cached music files asynchronously and update the library';

  @override
  String get networkNewFolder => 'New folder';

  @override
  String get manageServers => 'Manage servers';

  @override
  String get currentServer => 'Current server';

  @override
  String get networkRetry => 'Retry';

  @override
  String get emptyDirectory => 'Empty directory';

  @override
  String get directory => 'Directory';

  @override
  String get cueFile => 'CUE file';

  @override
  String get playVideo => 'Play video';

  @override
  String get moreActions => 'More actions';

  @override
  String get cancelSelection => 'Clear selection';

  @override
  String get selectAll => 'Select all';

  @override
  String get cacheMusic => 'Cache music';

  @override
  String get copyTo => 'Copy to';

  @override
  String get moveTo => 'Move to';

  @override
  String get downloadAction => 'Download';

  @override
  String get accountRequired => 'Add a WebDAV server first';

  @override
  String get syncTitle => 'Sync and backup';

  @override
  String get syncIntro =>
      'Credentials, playlists, and the music library share one remote path. Pick a source and enter the path below.';

  @override
  String get syncAll => 'Sync all';

  @override
  String get scheduledSync => 'Scheduled sync';

  @override
  String get manualOnly => 'Disabled; manual sync only';

  @override
  String autoSync(Object interval) {
    return 'Auto sync $interval';
  }

  @override
  String get remotePath => 'Remote path';

  @override
  String get remotePathSubtitle =>
      'Credentials, music library, playlists, and backups are stored below this path';

  @override
  String get selectServer => '1. Choose source';

  @override
  String get path => '2. Path';

  @override
  String get pathExample =>
      'For example, enter /player; the music library will be under /player/library/music/';

  @override
  String get apply => 'Apply';

  @override
  String get encryptionKey => 'Unified encryption key (chosen by you)';

  @override
  String get encryptionKeyHint =>
      'Stored only on this device; leaving it empty stores data in plain text.';

  @override
  String get keyNotSet =>
      'Current: not set (passwords in credentials and backups are plain text)';

  @override
  String keySet(Object length) {
    return 'Current: set (length $length)';
  }

  @override
  String get saveKey => 'Save key';

  @override
  String get keySaved => 'Encryption key saved on this device';

  @override
  String operationFailed(Object error) {
    return 'Operation failed: $error';
  }

  @override
  String get rebuildThreshold => 'Rebuild prompt threshold';

  @override
  String get cloudFragmentCount => 'Cloud fragment count';

  @override
  String get rebuildThresholdHint =>
      'Prompt for a rebuild at this count (2–500)';

  @override
  String get confirm => 'Confirm';

  @override
  String get exitConfirm => 'Exit the app? Playback will stop.';

  @override
  String get menu => 'Menu';

  @override
  String get aboutTitle => 'About';

  @override
  String aboutVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get aboutCiVersion =>
      'CI pre-releases write versionName (with a short hash) and an incrementing versionCode for in-place installation.';

  @override
  String get aboutDescription =>
      'A cloud multimedia viewing and management tool.';

  @override
  String get aboutCredits => 'Credits';

  @override
  String get aboutImplementation =>
      'Implementation: Grok Bot, DeepSeek Harness';

  @override
  String get aboutConcept => 'Project direction and requirements: SenkjM';

  @override
  String get aboutLicense => 'License';

  @override
  String get aboutLicenseText =>
      'This project is licensed under the GNU Affero General Public License v3.0 (AGPL-3.0).\\n\\nYou may use, modify, and distribute this software freely, but modified versions or network services based on it must publish the complete corresponding source under AGPL-3.0. See the LICENSE file in the repository for the full text.';

  @override
  String get aboutOpenSourceLicenses => 'Open-source licenses';

  @override
  String get fileExtSaved => 'Extension settings saved';

  @override
  String get fileExtIntro =>
      'Files are identified by extension; separate multiple extensions with spaces or commas. Changes take effect after returning to the network library. Each category below has a tap action used by the network library; the multi-select toolbar and More menu follow the same rules.';

  @override
  String get fileCatMusic => 'Music files';

  @override
  String get fileCatVideo => 'Video files';

  @override
  String get fileCatCue => 'CUE files';

  @override
  String get fileCatComic => 'Comic files';

  @override
  String get fileCatOther => 'Other files';

  @override
  String get comicDefaultInExtensionsHint =>
      'Tap behaviour is managed in the manga library settings';

  @override
  String get mangaTapBehaviorHint =>
      'Tapping a comic file adds it to the manga library; use multi-select or “More” to download';

  @override
  String fileExtDefaultAction(Object action) {
    return 'Tap action: $action';
  }

  @override
  String fileExtCueNote(Object action) {
    return 'Tap action: $action (CUE reading parses segments and downloads the whole group)';
  }

  @override
  String fileExtOtherNote(Object action) {
    return 'Tap action: $action (extensions not in the three lists above download to the system download folder)';
  }

  @override
  String get fileExtTapAction => 'Tap action';

  @override
  String get fileExtHintExample => 'e.g. mp3 flac m4a';

  @override
  String get fileExtListLabel => 'Extension list';

  @override
  String get restoreDefault => 'Restore default';

  @override
  String get dlPartFilesTitle => 'Resumable download temp files';

  @override
  String get dlPartFilesIntro =>
      'Retries after network interruptions resume from partial files. Files must be kept to resume, so these are limits: anything beyond them is cleaned automatically (orphan files with no download task are also cleaned).';

  @override
  String get dlRetainDuration => 'Retention period';

  @override
  String get unitHours => 'hours';

  @override
  String get dlTotalSizeLimit => 'Total size limit';

  @override
  String get dlCleanNow => 'Clean now';

  @override
  String get dlCleanNowSub =>
      'Delete expired partial files per the limits above';

  @override
  String get dlNothingToClean => 'No partial files to clean';

  @override
  String dlCleanedCount(Object count) {
    return 'Cleaned $count partial files';
  }

  @override
  String dlFieldNotNumber(Object field) {
    return 'Enter a number for $field';
  }

  @override
  String dlFieldClamped(
    Object field,
    Object max,
    Object min,
    Object unit,
    Object value,
  ) {
    return '$field must be between $min~$max$unit; saved as $value';
  }

  @override
  String dlRangeHint(Object max, Object min, Object unit) {
    return 'Range $min ~ $max $unit; values outside are saved at the boundary';
  }

  @override
  String get playlistQueueEmpty => 'The current play queue is empty';

  @override
  String playlistQueueDefaultName(Object day, Object month) {
    return 'Playlist $month/$day';
  }

  @override
  String get playlistCreateFromQueue => 'Create from current queue';

  @override
  String playlistCreateFromQueueBody(Object count) {
    return 'Copy $count tracks from the current queue into a new playlist.';
  }

  @override
  String get playlistAddQueueToExisting => 'Add to existing playlist';

  @override
  String playlistAddQueueToExistingBody(int count) {
    return 'Add $count tracks from the current queue to an existing playlist (duplicates are skipped).';
  }

  @override
  String get playlistNameLabel => 'Playlist name';

  @override
  String get create => 'Create';

  @override
  String playlistCreated(Object name) {
    return 'Created playlist \"$name\"';
  }

  @override
  String get playlistNew => 'New playlist';

  @override
  String get nameLabel => 'Name';

  @override
  String get playlistsTitle => 'Playlists';

  @override
  String get playlistSyncTooltip => 'Sync from WebDAV';

  @override
  String get playlistSynced => 'Playlists synced';

  @override
  String playlistSyncFailed(Object error) {
    return 'Sync failed: $error';
  }

  @override
  String get playlistsEmpty =>
      'No playlists yet: tap + in the top-right, or long-press tracks in the library.';

  @override
  String playlistTrackCount(Object count) {
    return '$count tracks';
  }

  @override
  String get playlistRename => 'Rename playlist';

  @override
  String get save => 'Save';

  @override
  String get playlistDelete => 'Delete playlist';

  @override
  String playlistDeleteConfirm(Object name) {
    return 'Delete \"$name\"? The corresponding files on this device and WebDAV will be removed.';
  }

  @override
  String get rename => 'Rename';

  @override
  String get playlistNewEllipsis => 'New playlist…';

  @override
  String get playlistAddTo => 'Add to playlist';

  @override
  String get playlistAdded => 'Added to playlist';

  @override
  String playlistAddMany(Object count) {
    return 'Add $count tracks to playlist';
  }

  @override
  String playlistAddedMany(Object count) {
    return 'Added $count tracks to playlist';
  }

  @override
  String get playlistNotFound => 'Playlist not found';

  @override
  String get playlistAddFromLibrary => 'Add from library';

  @override
  String get playlistEmpty =>
      'This playlist is empty. Add tracks from the library.';

  @override
  String playlistMissingInLibrary(Object name) {
    return 'Not in library · $name';
  }

  @override
  String get libraryEmpty => 'The music library is empty';

  @override
  String get notDownloaded => 'Not downloaded';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get tapToDownload => 'Tap to download';

  @override
  String get streamNotConnected =>
      'WebDAV is not connected; streaming is unavailable';

  @override
  String get playlistSheetTitle => 'Play queue';

  @override
  String get searchList => 'Search list';

  @override
  String get noMatchingTracks => 'No matching tracks';

  @override
  String get streamUrlFailed =>
      'Failed to build the stream URL. Check the account settings.';

  @override
  String get loading => 'Loading…';

  @override
  String get back => 'Back';

  @override
  String seekSeconds(Object seconds) {
    return '${seconds}s';
  }

  @override
  String get previousTrack => 'Previous track';

  @override
  String get pause => 'Pause';

  @override
  String get play => 'Play';

  @override
  String get nextTrack => 'Next track';

  @override
  String playbackFailed(Object error) {
    return 'Playback failed: $error';
  }

  @override
  String get newFolder => 'New folder';

  @override
  String get addAction => 'Add';

  @override
  String get uploadAction => 'Upload';

  @override
  String get uploadFiles => 'Upload files';

  @override
  String get uploadFolder => 'Upload folder';

  @override
  String get uploadFolderEmpty => 'The selected folder has no files';

  @override
  String uploadQueuedFiles(int count) {
    return '$count upload tasks queued';
  }

  @override
  String get uploadFolderPreparing => 'Reading the selected folder…';

  @override
  String get uploadQueued => 'Upload queued';

  @override
  String get close => 'Close';

  @override
  String get parentFolder => 'Parent folder';

  @override
  String get pickThisFolder => 'Choose this folder';

  @override
  String get noSubfolders => 'No subfolders in this directory';

  @override
  String movedItems(Object count) {
    return 'Moved $count items';
  }

  @override
  String copiedItems(Object count) {
    return 'Copied $count items';
  }

  @override
  String failedWith(Object reason) {
    return 'Failed: $reason';
  }

  @override
  String movePartialResult(Object done, Object failed, Object reason) {
    return '$done succeeded, $failed failed: $reason';
  }

  @override
  String get nowPlayingQueueTitle => 'Now playing queue';

  @override
  String nowPlayingQueueCount(Object count) {
    return 'Now playing queue ($count)';
  }

  @override
  String get nowPlayingQueueEmpty =>
      'No play queue yet.\nStart playing from the library or network library to fill this.';

  @override
  String get queueAdd => 'Add';

  @override
  String get queueAddPlayNow => 'Play now (insert)';

  @override
  String get queueAddToEnd => 'Add to end';

  @override
  String get playbackQueueClearConfirm => 'Clear the now-playing queue?';

  @override
  String get playbackQueueClearBody =>
      'Clears the current play queue. Playlists, user folders, and caches are kept.';

  @override
  String get playbackQueueCleared => 'Play queue cleared';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String playerChipAlbumArtist(Object artist) {
    return 'Album artist · $artist';
  }

  @override
  String playerChipTrackNumber(Object n, Object total) {
    return 'Track $n/$total';
  }

  @override
  String playerChipTrackNoTotal(Object n) {
    return 'Track $n';
  }

  @override
  String playerChipDiscNumber(Object n, Object total) {
    return 'Disc $n/$total';
  }

  @override
  String playerChipDiscNoTotal(Object n) {
    return 'Disc $n';
  }

  @override
  String get playerRowAccount => 'Account';

  @override
  String get playerRowServer => 'Server';

  @override
  String get playerRowRemotePath => 'Remote path';

  @override
  String get playerRowFileName => 'File name';

  @override
  String get playerRowType => 'Type';

  @override
  String get playerRowCueNoteKey => 'Note';

  @override
  String get playerRowCueNote =>
      'Sliced from CUE; playback and cache share the source audio.';

  @override
  String get playerRowCueFile => 'CUE file';

  @override
  String get playerRowSourceAudio => 'Source audio';

  @override
  String get playerRowCueTrackIndex => 'CUE track #';

  @override
  String get playerClipEnd => 'End';

  @override
  String get playerRowClipRange => 'Clip range';

  @override
  String get playerRowLocalCache => 'Local cache';

  @override
  String get playerNotDownloaded => 'Not downloaded';

  @override
  String get playerRowFileSize => 'File size';

  @override
  String get playerFileDetails => 'File details';

  @override
  String get copyAll => 'Copy all';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String copiedKey(Object key) {
    return 'Copied: $key';
  }

  @override
  String get tagsUpdatedFromLocal => 'Tags updated from the local file';

  @override
  String get tagsNeedDownloadFirst =>
      'This track is not cached yet. Download it before refreshing tags.';

  @override
  String get updateThisTrackTags => 'Refresh tags for this track';

  @override
  String get playerSourceCached => 'Cached';

  @override
  String get playerSourceStreaming => 'Streaming';

  @override
  String get nowPlaying => 'Now playing';

  @override
  String get noTrackSelected => 'No track selected';

  @override
  String get dlSavedToGallery => 'Saved to system gallery';

  @override
  String get dlTargetGallery => 'Target: system gallery';

  @override
  String get dlSavedToDownloads => 'Saved to Downloads';

  @override
  String get dlTargetDownloads => 'Target: Downloads';

  @override
  String get rebuildHintThreshold => 'Rebuild hint threshold';

  @override
  String get cloudFragmentCountLabel => 'Cloud fragments';

  @override
  String get cloudFragmentCountHelper =>
      'A rebuild is suggested when this count is reached (2–500)';

  @override
  String get unifiedEncryptionKey => 'Unified encryption key (you choose)';

  @override
  String get unifiedEncryptionKeyHint =>
      'Stored on this device only; blank stores in plain text.';

  @override
  String get keyNotSetLong =>
      'Current: not set (passwords in credentials and backups are plain text)';

  @override
  String keySetLong(Object length) {
    return 'Current: set (length $length)';
  }

  @override
  String get keySavedNotice => 'Encryption key saved on this device';

  @override
  String get overwriteLibraryTitle => 'Overwrite library from cloud';

  @override
  String get overwriteLibraryBody =>
      'Downloads the library database from the cloud and overwrites the local one.';

  @override
  String get overwriteLibraryNote =>
      'Local index, tags, and unsynced changes are replaced by the cloud copy; downloaded audio, covers, and caches are kept.';

  @override
  String get overwriteLibraryAction => 'Overwrite';

  @override
  String get overwriteLibraryPhrase => 'Type YES to confirm overwriting';

  @override
  String get destroyLibraryTitle => 'Destroy music library?';

  @override
  String get destroyLibraryBody =>
      'Destroys the local library track by track: each track’s cached audio, covers, and library rows are deleted, leaving one tombstone each.';

  @override
  String get destroyLibraryNote =>
      'Deletion records upload on the next sync; a cloud rebuild cannot restore destroyed content. Auto-sync is turned off afterwards.';

  @override
  String get destroyLibraryAction => 'Destroy music library';

  @override
  String get destroyLibraryPhrase => 'Type YES to confirm destroying';

  @override
  String destroyLibraryDone(Object count) {
    return 'Destroyed $count tracks; deletion records upload on next sync, scheduled sync off';
  }

  @override
  String readCloudLibraryFailed(Object error) {
    return 'Failed to read cloud library: $error';
  }

  @override
  String get tidyCloudLibraryTitle => 'Tidy cloud library';

  @override
  String get missingFragments =>
      'Some fragments are missing; only a rebuild can fix it.';

  @override
  String missingFragmentName(Object name) {
    return '• Missing $name';
  }

  @override
  String get orphanFiles =>
      'Orphan files: not referenced by the manifest, deletable.';

  @override
  String get auditHealthy => 'Everything is consistent. Nothing to do.';

  @override
  String get deleteOrphans => 'Delete orphans';

  @override
  String get rebuildFromLocal => 'Rebuild from this device';

  @override
  String orphansDeleted(Object count) {
    return 'Deleted $count orphan files';
  }

  @override
  String get restoreConfirmTitle => 'Confirm restore';

  @override
  String get restoreConfirmBody =>
      'The backup will overwrite local account credentials, music, manga, folders, and playlists. Irreversible.';

  @override
  String get restorePassphraseMismatchTitle => 'Backup passphrase may be wrong';

  @override
  String get restorePassphraseMismatchBody =>
      'The passphrase did not pass verification. Continuing the restore may cause unexpected problems (for example password fields becoming empty ciphertext). Cancel to correct the passphrase, or force-continue with the existing restore logic.';

  @override
  String get restoreContinue => 'Continue';

  @override
  String get restoreForceContinue => 'Force continue';

  @override
  String get restoreCancelled => 'Restore cancelled';

  @override
  String get restore => 'Restore';

  @override
  String exportedTo(Object fileName, Object location) {
    return 'Exported to $location: $fileName';
  }

  @override
  String exportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String pickFileFailed(Object error) {
    return 'Failed to pick a file: $error';
  }

  @override
  String get pasteBase64First => 'Paste the backup content (Base64) first';

  @override
  String remoteRootUpdated(Object path) {
    return 'Remote path updated: $path';
  }

  @override
  String get remoteRootRequired => 'Enter a remote path first';

  @override
  String get derivedPathCredentials => 'Credentials';

  @override
  String get derivedPathPlaylists => 'Playlists';

  @override
  String get derivedPathLibrary => 'Library';

  @override
  String get derivedPathBackups => 'All backups';

  @override
  String get syncAndBackup => 'Backup and sync';

  @override
  String get syncIntroLong =>
      'Credentials, playlists, and the library share one remote path: pick a source and fill in the path below.';

  @override
  String get scheduledSyncOff => 'Off; manual sync only';

  @override
  String scheduledSyncAuto(Object interval) {
    return '$interval auto sync';
  }

  @override
  String get remotePathSubtitleLong =>
      'Credentials, playlists, library, and backups all live under this path';

  @override
  String get needWebdavServer => 'Add a WebDAV server first.';

  @override
  String get selectCloudDrive => '① Pick a source';

  @override
  String get pathStep => '② Path';

  @override
  String get pathExampleLong =>
      'e.g. /player puts the music library at /player/library/music/';

  @override
  String get credentialsSection => 'Credentials';

  @override
  String credentialsSectionDesc(Object path) {
    return 'Cloud $path: all drive accounts; password fields encrypted, unsupported account types are skipped when restoring.';
  }

  @override
  String get encryptPasswordField => 'Encrypt password fields';

  @override
  String get encryptPasswordOn =>
      'Passwords left empty when the passphrase mismatches';

  @override
  String get encryptPasswordOff => 'Passwords stored in plain text';

  @override
  String lastAutoScan(Object time) {
    return 'Last auto scan: $time';
  }

  @override
  String get uploadCredentials => 'Upload credentials';

  @override
  String get downloadCredentials => 'Download credentials';

  @override
  String get playlistsSection => 'Playlists';

  @override
  String playlistsSectionDesc(Object path) {
    return 'Two-way sync. A playlist stays one document (last write wins); each playlist also has a deletion pack so another device cannot upload a removed playlist or track back: $path';
  }

  @override
  String get syncPlaylistsNow => 'Sync playlists now';

  @override
  String get compactPlaylistDeletions => 'Clear deletion records';

  @override
  String get compactPlaylistDeletionsHint =>
      'Treat the current playlists as the snapshot and delete each playlist\'s deletion pack. No scheduled prompt.';

  @override
  String get librarySection => 'Library';

  @override
  String librarySectionDesc(Object path) {
    return '${path}index.json manifest + lib/seg/del shards; only changes upload, deletions land on rebuild.';
  }

  @override
  String cloudFragmentsLine(Object count, Object hint, Object size) {
    return 'Cloud fragments: $count (about $size)$hint';
  }

  @override
  String get cloudFragmentsHint => ' · rebuild suggested';

  @override
  String get syncAction => 'Sync';

  @override
  String get rebuildAction => 'Rebuild';

  @override
  String get tidyAction => 'Tidy';

  @override
  String rebuildHintNow(Object count, Object target) {
    return 'Cloud fragments: $count now; a rebuild is suggested at $target';
  }

  @override
  String rebuildHintTarget(Object target) {
    return 'A rebuild is suggested at $target cloud fragments';
  }

  @override
  String get customThreshold => 'Custom…';

  @override
  String customThresholdValue(Object count) {
    return 'Custom ($count)';
  }

  @override
  String get allBackupsSection => 'All backups';

  @override
  String allBackupsSectionDesc(Object path) {
    return 'Writes credentials + music + manga + folders + playlists into one archive at $path.';
  }

  @override
  String get startBackup => 'Start backup';

  @override
  String get readBackupsUnderPath => 'Read backups under this path';

  @override
  String get backupToRestore => 'Backup to restore';

  @override
  String get restoreFromSelectedBackup => 'Restore from the selected backup';

  @override
  String get localImportExportSection => 'Local import/export';

  @override
  String get localImportExportDesc =>
      'Export and import use the same key above.';

  @override
  String get exportToDownloads => 'Export to system Downloads';

  @override
  String get exportReadableJson =>
      'Export readable JSON (debugging, no covers)';

  @override
  String get importFromLocalFile => 'Import from a local file…';

  @override
  String get pasteBase64Label => 'Or paste backup content (Base64)';

  @override
  String get importFromPaste => 'Import from pasted content';

  @override
  String get processing => 'Working…';

  @override
  String get rebuildCloudLibraryTitle => 'Rebuild cloud library';

  @override
  String get rebuildCloudLibraryDesc =>
      'Rewrites every shard from this device and materialises deletions.';

  @override
  String get tracksPerShard => 'Tracks per shard';

  @override
  String get embedCoversInShards => 'Embed cover thumbnails in shards';

  @override
  String get embedCoversInShardsDesc =>
      'Each track stores its own copy, no dedupe; off means no covers in the cloud';

  @override
  String get estimating => 'Estimating…';

  @override
  String get estimateUnavailable => 'Estimate unavailable';

  @override
  String get fileExtTapBehavior => 'Tap action';

  @override
  String readBackupsListFailed(Object error) {
    return 'Failed to read the backup list: $error';
  }

  @override
  String get trackStateQueued => 'Queued';

  @override
  String get trackStateDownloading => 'Downloading';

  @override
  String get trackStateReady => 'Ready';

  @override
  String get trackStatePlaying => 'Playing';

  @override
  String get trackStateError => 'Error';

  @override
  String get playQueueTitle => 'Play queue';

  @override
  String get webdavErrorPerm => 'Permission error';

  @override
  String get webdavErrorGeneric => 'Operation failed';

  @override
  String get dialogOk => 'OK';

  @override
  String get destroyInProgress => 'Destroying…';

  @override
  String processedOfTotal(Object processed, Object total) {
    return '$processed / $total processed';
  }

  @override
  String get destroyStopHint =>
      'Stop or back will finish after the current track; destroyed tracks will not be restored.';

  @override
  String get actionStop => 'Stop';

  @override
  String get tagRefreshInProgress => 'Updating tags…';

  @override
  String get tagRefreshStopHint =>
      'Reads local cache only; updated tracks are kept after stopping.';

  @override
  String get tagRefreshPreparing => 'Preparing…';

  @override
  String get recoveryTitle => 'Local data recovery needed';

  @override
  String get recoveryHeading => 'Database initialization failed';

  @override
  String get recoveryBody =>
      'Export all local databases first, then clear and re-enter the app.';

  @override
  String get recoveryNothingToExport => 'No local database found to export';

  @override
  String recoveryExportedCount(Object count, Object ok) {
    return 'Exported $ok / $count database files to Downloads';
  }

  @override
  String recoveryExportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String get recoveryClearTitle => 'Clear local databases?';

  @override
  String get recoveryClearContent =>
      'Export first. After clearing, reopen the app and reconfigure sources and the local index.';

  @override
  String recoveryClearPartial(int removed, String names) {
    return 'Deleted $removed file(s); $names are still in use and could not be removed.';
  }

  @override
  String recoveryClearedCount(Object count) {
    return 'Cleared $count database files; please reopen the app';
  }

  @override
  String get recoveryExportAll => 'Export all local databases';

  @override
  String get recoveryClearAndExit => 'Clear and exit';

  @override
  String get recoveryClearAndReenter => 'Clear data and re-enter';

  @override
  String get dialogCancel => 'Cancel';

  @override
  String get fileActionIsFolder =>
      'This is a folder; file actions do not apply';

  @override
  String fileActionNotApplicable(Object action, Object category) {
    return '\"$action\" does not apply to $category';
  }

  @override
  String get fileActionNotApplicableGeneric =>
      'This action does not apply to this file';

  @override
  String get catMusicFile => 'music file';

  @override
  String get catVideoFile => 'video file';

  @override
  String get catCueFile => 'CUE file';

  @override
  String get catComicFile => 'comic file';

  @override
  String get catOtherFile => 'regular file';

  @override
  String get videoGestureNone => 'None';

  @override
  String get videoGestureBack10s => 'Back 10 s';

  @override
  String get videoGestureForward10s => 'Forward 10 s';

  @override
  String get videoGestureBack30s => 'Back 30 s';

  @override
  String get videoGestureForward30s => 'Forward 30 s';

  @override
  String get videoGestureHoldSpeedUp => 'Hold to speed up (release to restore)';

  @override
  String get videoGesturePlayPause => 'Play / pause';

  @override
  String get videoSubtitleVisible => 'Show subtitles';

  @override
  String get videoSubtitleHidden => 'Hidden';

  @override
  String get videoTapOpen => 'Open video';

  @override
  String get videoTapDownload => 'Download';

  @override
  String get musicTapDownload => 'Download music';

  @override
  String get musicTapPlayCached =>
      'Play (from cache when available, otherwise download)';

  @override
  String get libSortByName => 'By name';

  @override
  String get libSortByAlbumTrack => 'By album track order';

  @override
  String get cueMultiSliceLabel => 'CUE multi-track slice';

  @override
  String get artistUnknown => 'Unknown artist';

  @override
  String get albumUnknown => 'Unknown album';

  @override
  String get snackGotIt => 'Got it';

  @override
  String get rootFolder => 'Root';

  @override
  String folderPickerTitle(Object folder, Object purpose) {
    return '$purpose: $folder';
  }

  @override
  String get webdavErrorPermDetail =>
      'Insufficient permissions or not authorized (401/403)';

  @override
  String itemWithMessage(Object message, Object name) {
    return '$name: $message';
  }

  @override
  String accountWithName(Object name, Object user) {
    return '$name ($user)';
  }

  @override
  String labelValuePair(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String syncOperationFailed(Object error) {
    return 'Operation failed: $error';
  }

  @override
  String get syncUnknownError => 'unknown error';

  @override
  String get syncNoChanges => 'No changes';

  @override
  String get syncListSep => '; ';

  @override
  String get syncNotePrefix => 'Note: ';

  @override
  String get nameJoiner => ', ';

  @override
  String get progressPreparing => 'Preparing…';

  @override
  String get progressDone => 'Done';

  @override
  String get progressScanningCloudCredentials => 'Scanning cloud credentials…';

  @override
  String get progressScanningPlaylists => 'Scanning playlists…';

  @override
  String get progressUploadingCredentials => 'Uploading credentials…';

  @override
  String get progressDownloadingCredentials => 'Downloading credentials…';

  @override
  String get progressMergingPlaylists => 'Merging playlists…';

  @override
  String get progressCompactingPlaylistDeletions =>
      'Clearing playlist deletion records…';

  @override
  String get progressReadingCloudIndex => 'Reading cloud library index…';

  @override
  String progressAdoptingCloudTracks(Object count) {
    return 'Adopting $count cloud tracks…';
  }

  @override
  String progressUploadingTombstones(Object count) {
    return 'Uploading $count deletion records…';
  }

  @override
  String progressAppendingSegments(Object count) {
    return 'Appending $count tracks to cloud segments…';
  }

  @override
  String get progressUploadingFullShards => 'Uploading full library shards…';

  @override
  String get progressPackingBackup =>
      'Packing credentials / music / manga / folders / playlists…';

  @override
  String get progressDownloadingRestore => 'Downloading and restoring…';

  @override
  String get progressGeneratingBackup => 'Generating backup…';

  @override
  String get progressWritingDownloads => 'Writing to Downloads…';

  @override
  String get progressUnpackingRestore => 'Unpacking and restoring…';

  @override
  String get warnCredentialsSkippedNoKey =>
      'Credential sync skipped (no unified encryption key set)';

  @override
  String warnCredentialScanSkipped(Object e) {
    return 'Credential scan skipped: $e';
  }

  @override
  String warnLeftoverTombstones(Object count) {
    return '$count tombstones remain after rebuild (a live row and tombstone coexist); please inspect the data';
  }

  @override
  String stepPlaylistsMerged(Object count) {
    return 'Playlists merged ($count)';
  }

  @override
  String stepCredentialsUploaded(Object count) {
    return 'Credentials synced to cloud ($count servers)';
  }

  @override
  String get stepCloudNoCredentials => 'No credential file in the cloud';

  @override
  String stepPlaylistsSynced(Object count) {
    return 'Playlists synced ($count)';
  }

  @override
  String get stepPlaylistDeletionsCompacted =>
      'Playlist deletion records cleared';

  @override
  String get stepIncrementalNoChange =>
      'Incremental sync: no changes (nothing uploaded)';

  @override
  String stepIncrementalUploaded(
    Object adopted,
    Object tombs,
    Object uploaded,
  ) {
    return 'Incremental sync: uploaded $uploaded, adopted $adopted, deleted $tombs';
  }

  @override
  String stepClearedDeadTombstones(Object count) {
    return 'Cleaned up $count stale tombstones';
  }

  @override
  String stepRebuildDone(Object localCount, Object rev, Object shards) {
    return 'Rebuild done: $shards shards, base covers up to rev $rev ($localCount local tracks)';
  }

  @override
  String get stepBackupDone => 'Backup complete';

  @override
  String get stepRestoreDone => 'Restore complete';

  @override
  String get stepLocalBackupImported => 'Local backup imported';

  @override
  String get errNoWebdavAccount => 'Add a WebDAV account first';

  @override
  String vaultSummaryAccounts(Object imported, Object updated) {
    return 'Accounts: $imported added, $updated updated; ';
  }

  @override
  String vaultSummaryPasswords(
    Object passwordsMissing,
    Object passwordsRestored,
  ) {
    return '$passwordsRestored passwords restored, $passwordsMissing left empty';
  }

  @override
  String get vaultSummaryMissingNote =>
      ' (unified decryption key missing; you can fill them in later)';

  @override
  String vaultSummarySkipped(Object count) {
    return '; $count unsupported drive types skipped';
  }

  @override
  String get vaultSyncedEncrypted =>
      'Account credentials synced to cloud (passwords encrypted)';

  @override
  String get vaultSyncedPlaintext =>
      'Account credentials synced to cloud (plaintext passwords)';

  @override
  String vaultCloudNoFile(Object remotePath) {
    return 'No credential file in the cloud ($remotePath); skipped';
  }

  @override
  String vaultRestoredFromCloud(Object summary) {
    return 'Account credentials restored from cloud: $summary';
  }

  @override
  String get errVaultDestNotConfigured =>
      'Credential sync destination drive is not configured';

  @override
  String get errBackupDestNotConfigured =>
      'Backup destination drive is not configured';

  @override
  String backupDoneLatest(Object remote, Object size) {
    return 'Backed up to $remote ($size; latest updated)';
  }

  @override
  String get errBackupEncryptedNeedPassphrase =>
      'This backup is encrypted; enter the passphrase';

  @override
  String get errBackupUnrecognizedContent => 'Unrecognized backup content';

  @override
  String backupRestoredFull(Object count) {
    return 'Backup restored: $count servers, library and playlists written back';
  }

  @override
  String backupRestoredMissingPasswords(Object missing) {
    return 'Backup restored, but passwords for these servers could not be decrypted and were left empty: $missing. Please fill them in under Accounts.';
  }

  @override
  String errNotBackupArchive(Object kind) {
    return 'This is a $kind file, not a backup archive';
  }

  @override
  String errPlaylistKindMismatch(Object expected, Object kind) {
    return 'This is a $kind file, not a playlist document (expected $expected)';
  }

  @override
  String get errPlaylistMissingId =>
      'Playlist document has no playlistId and cannot be identified';

  @override
  String errPlaylistDeletionKindMismatch(Object expected, Object kind) {
    return 'This is a $kind file, not a playlist deletion pack (expected $expected)';
  }

  @override
  String get errPlaylistDeletionMissingId =>
      'Playlist deletion pack has no playlistId and cannot be identified';

  @override
  String errVaultKindMismatch(Object expected, Object kind) {
    return 'This is a $kind file, not a credential vault (expected $expected)';
  }

  @override
  String estimateLabelWithCovers(Object shards, Object sizeLabel) {
    return '~$shards shards · with covers, about $sizeLabel';
  }

  @override
  String estimateLabelNoCovers(Object shards, Object sizeLabel) {
    return '~$shards shards · without covers, about $sizeLabel';
  }

  @override
  String auditBaseShards(Object count) {
    return '$count base shards';
  }

  @override
  String auditSegments(Object count) {
    return '$count segments';
  }

  @override
  String auditTombstones(Object count) {
    return '$count tombstones';
  }

  @override
  String auditTotalBytes(Object size) {
    return 'total $size';
  }

  @override
  String auditOrphans(Object count) {
    return '$count orphan files';
  }

  @override
  String auditMissing(Object count) {
    return '$count missing files';
  }

  @override
  String get exportErrUnsupportedPlatform =>
      'Current platform cannot write to the system gallery/Downloads';

  @override
  String exportErrSourceMissing(Object detail) {
    return 'Source file does not exist: $detail';
  }

  @override
  String exportErrBadNativeResponse(Object detail) {
    return 'Export failed: native returned $detail';
  }

  @override
  String get exportErrFailed => 'Export failed';

  @override
  String exportErrFailedWith(Object detail) {
    return 'Export failed: $detail';
  }

  @override
  String get exportErrChannelUnavailable =>
      'Native export channel unavailable (full APK required)';

  @override
  String get pickerErrUnsupportedPlatform =>
      'Current platform has no system file picker';

  @override
  String get pickerErrBadResponse =>
      'File picker returned an unexpected response';

  @override
  String get pickerErrFailed => 'File pick failed';

  @override
  String get pickerErrChannelUnavailable =>
      'Native file picker unavailable (full APK required)';

  @override
  String get locationSystemGallery => 'system gallery';

  @override
  String get locationDownloads => 'Downloads';

  @override
  String locationDownloadsSubdir(Object dir) {
    return 'Downloads/$dir';
  }

  @override
  String get dlChannelProgressName => 'Sync progress';

  @override
  String get dlChannelProgressDesc => 'Progress of the active task queue';

  @override
  String get dlChannelDoneName => 'Sync complete';

  @override
  String get dlChannelDoneDesc => 'Summary once all syncs finish';

  @override
  String dlDoneCancelledCount(Object count) {
    return 'Cancelled $count';
  }

  @override
  String dlDoneFailedCount(Object count) {
    return 'Failed $count';
  }

  @override
  String dlDoneOkCount(Object count) {
    return 'Succeeded $count';
  }

  @override
  String get dlDoneSep => ' · ';

  @override
  String dlDoneTitle(Object parts) {
    return 'Sync complete: $parts';
  }

  @override
  String get dlErrCueMalformed =>
      'Unparseable CUE: standard FILE + TRACK/INDEX required';

  @override
  String get dlErrOffline => 'Network unavailable';

  @override
  String get dlErrQueueCleared => 'Queue cleared';

  @override
  String dlErrQueueSchemaDrift(Object raw) {
    return 'Task queue database schema is too old ($raw). Restart the app to upgrade it.';
  }

  @override
  String dlErrSourceUnbound(Object source) {
    return 'Source drive not bound ($source)';
  }

  @override
  String get dlErrWritePublicFailed => 'Failed to write to public storage';

  @override
  String dlNetworkInterruptedRetry(Object attempts, Object max) {
    return 'Network interrupted, retrying ($attempts/$max)';
  }

  @override
  String dlOfflineRetryWait(Object attempts, Object max, Object seconds) {
    return 'Network unavailable, retrying in ${seconds}s ($attempts/$max)';
  }

  @override
  String dlRetryExhausted(Object max, Object reason) {
    return 'Failed after $max retries: $reason';
  }

  @override
  String netLoadGiveUpFailed(Object err, Object failures) {
    return '$err\n\nGave up after $failures automatic retries; waiting for manual retry.';
  }

  @override
  String netEnqueueFailed(Object err) {
    return 'Failed to enqueue download: $err';
  }

  @override
  String get netStreamingExperimental =>
      'Music streaming is off; enable it in Settings first';

  @override
  String get netParsingCue => 'Parsing CUE…';

  @override
  String netCueReadFailed(Object e) {
    return 'Failed to read CUE: $e';
  }

  @override
  String netCueGroupTitle(Object tracks) {
    return '$tracks';
  }

  @override
  String netCueGroupTitleMulti(Object files, Object tracks) {
    return '$tracks · $files';
  }

  @override
  String get netCueGroupSubtitle =>
      'Import the whole album into the music library as segments.';

  @override
  String netCueDownloadFailed(Object e) {
    return 'CUE download failed: $e';
  }

  @override
  String netItemSubtitle(Object action, Object category) {
    return '$category · Tap = $action';
  }

  @override
  String get netCacheFolderAudio => 'Cache audio in the folder';

  @override
  String get netCacheFolderAudioDesc =>
      'Scan recursively; audio goes to cache and music library';

  @override
  String get netDownloadWholeFolder => 'Download the whole folder';

  @override
  String get netDownloadWholeFolderDesc =>
      'Download the directory tree recursively, regardless of file type';

  @override
  String get netDefaultActionFromSettings => 'Default action from Settings';

  @override
  String get netExperimentalNoDownload => 'No download, not added to library';

  @override
  String get netDownloadToGallery => 'Download to system gallery';

  @override
  String get netDownloadToGalleryDesc => 'Save to Movies/WebdavMediaManager';

  @override
  String get netCopyTo => 'Copy to…';

  @override
  String get netMoveTo => 'Move to…';

  @override
  String get netNewName => 'New name';

  @override
  String get netTapDownload => 'Tap to download';

  @override
  String netSelectedCount(Object n) {
    return '$n selected';
  }

  @override
  String get netCachingMusic => 'Caching music…';

  @override
  String get netNoNewAudio => 'No new audio here';

  @override
  String get netEnqueueing => 'Adding to task queue…';

  @override
  String get netNothingDownloadable =>
      'Nothing in the selection can be downloaded';

  @override
  String netEnqueuedCount(Object n) {
    return 'Added $n items';
  }

  @override
  String netEnqueueFailedFolders(Object n) {
    return 'Failed for $n folders';
  }

  @override
  String get netJoinSep => ', ';

  @override
  String get netFolder => 'Folder';

  @override
  String get netVideo => 'Video';

  @override
  String get netAudio => 'Audio';

  @override
  String get netFile => 'File';

  @override
  String get netConfirmDeleteTitle => 'Confirm deletion';

  @override
  String netConfirmDeleteMsg(Object name) {
    return 'Delete \"$name\"? This cannot be undone.';
  }

  @override
  String get ntfAllDone => 'All syncs complete';

  @override
  String ntfDoneCount(Object done, Object total) {
    return 'Completed $done / $total';
  }

  @override
  String ntfDoneCountPercent(Object done, Object percent, Object total) {
    return 'Overall progress $percent% · Completed $done / $total';
  }

  @override
  String get ntfDoneWithFailures => 'Sync finished (with failures)';

  @override
  String ntfDownloadingTitle(Object index, Object total) {
    return 'Syncing (item $index / $total)';
  }

  @override
  String get ntfImportanceOff => 'Off';

  @override
  String get ntfImportanceMin => 'Min';

  @override
  String get ntfImportanceLow => 'Low';

  @override
  String get ntfImportanceDefault => 'Default';

  @override
  String get ntfImportanceHigh => 'High';

  @override
  String get ntfImportanceMax => 'Max';

  @override
  String get ntfMediaChannelName => 'Music playback';

  @override
  String get ntfMediaChannelDesc => 'Now-playing music controls';

  @override
  String get ntfStatusBlocked =>
      'Off (re-enable in system notification settings)';

  @override
  String get ntfStatusChecking => 'Checking…';

  @override
  String get ntfStatusCreated => 'Created';

  @override
  String ntfStatusCreatedImportance(Object importance) {
    return 'Created · importance $importance';
  }

  @override
  String get ntfStatusNoChannels => 'No notification channels on this platform';

  @override
  String get ntfStatusNotCreated => 'Not created';

  @override
  String ntfSummaryCancelled(Object count) {
    return 'Cancelled: $count';
  }

  @override
  String ntfSummaryFailed(Object count) {
    return 'Failed: $count';
  }

  @override
  String ntfSummaryOk(Object count) {
    return 'Succeeded: $count';
  }

  @override
  String get ntfSelfTestAndroidOnly => 'Android only';

  @override
  String get ntfSelfTestBlocked =>
      'Notifications for this app are turned off by the system';

  @override
  String get ntfSelfTestBody => 'Test notification · 50% · Completed 0 / 1';

  @override
  String get ntfSelfTestSummary => 'Succeeded: 1 (test)';

  @override
  String libQueuedCount(Object count) {
    return 'Added $count syncs';
  }

  @override
  String libQueuedUnavailable(Object count) {
    return '$count sources unavailable';
  }

  @override
  String get libQueuedAdded => 'Added to sync';

  @override
  String get cueGroupDeleteTitle => 'Delete the entire CUE cache group?';

  @override
  String get cueGroupDeleteTitleMulti => 'Delete multiple CUE cache groups?';

  @override
  String get cueGroupDeleteBodyIntro => 'This will delete the whole group:';

  @override
  String cueGroupDeleteBodyIntroCount(Object count) {
    return 'This will delete $count CUE groups:';
  }

  @override
  String moreFilesCount(Object count) {
    return '…$count files in total';
  }

  @override
  String get cueGroupDeleteWhole => 'Delete group';

  @override
  String cueGroupDeleted(Object count) {
    return 'Deleted CUE cache group ($count files)';
  }

  @override
  String get cacheDeleteTitle => 'Delete local audio cache?';

  @override
  String cacheDeleteBodyOne(Object name) {
    return 'This will delete the audio cache of \"$name\"; tags and covers are kept.';
  }

  @override
  String cacheDeleteBodyMany(Object count) {
    return 'This will delete $count cache files; tags and covers are kept.';
  }

  @override
  String cacheDeletedCount(Object count) {
    return 'Deleted $count local audio caches';
  }

  @override
  String get destroyTracksTitle => 'Destroy the selected tracks?';

  @override
  String destroyTracksBody(Object count) {
    return 'This will destroy $count tracks (cache, library records, metadata, and covers). This cannot be undone.';
  }

  @override
  String get destroyTracksCueNote => '(CUE slices deleted as one group)';

  @override
  String get destroyAction => 'Destroy';

  @override
  String destroyedTracksCount(Object count) {
    return 'Destroyed $count tracks';
  }

  @override
  String get shareCueUnsupported => 'CUE tracks cannot be shared';

  @override
  String get shareCueUnsupportedAndNotLocal =>
      'CUE tracks cannot be shared; the remaining tracks are not downloaded';

  @override
  String get shareNotLocalOne =>
      'This track is not downloaded locally and cannot be shared';

  @override
  String get shareNotLocalAll =>
      'None of the selected tracks are downloaded; nothing to share';

  @override
  String shareCueSkipped(Object count) {
    return 'Skipped $count CUE tracks (not shareable)';
  }

  @override
  String shareNotLocalSkipped(Object count) {
    return 'Skipped $count tracks that are not downloaded';
  }

  @override
  String get shareNothingToShare => 'No files to share';

  @override
  String shareDoneCount(Object count) {
    return 'Shared $count files';
  }

  @override
  String shareFailed(Object reason) {
    return 'Share failed: $reason';
  }

  @override
  String get shareNameTitle => 'Share file name';

  @override
  String get shareRenameTemplateHint =>
      'Empty fields remove extra separators; the extension is always kept.';

  @override
  String get fileNameLabel => 'File name';

  @override
  String shareExtFixed(Object ext) {
    return 'The extension is fixed to $ext';
  }

  @override
  String shareOriginalFile(Object name) {
    return 'Original file: $name';
  }

  @override
  String get shareUseOriginalName => 'Use original name';

  @override
  String get shareAction => 'Share';

  @override
  String get searchPlaceholder => 'Search titles / artists / albums';

  @override
  String get searchAction => 'Search';

  @override
  String get closeSearch => 'Close search';

  @override
  String get sortTooltip => 'Sort';

  @override
  String get tabAlbums => 'Albums';

  @override
  String get tabArtists => 'Artists';

  @override
  String get tabTitles => 'Titles';

  @override
  String get tabGenres => 'Genres';

  @override
  String get libraryNoMatch => 'No matching tracks';

  @override
  String get genreEmpty =>
      'No genres yet: they appear after downloading tracks with genre metadata.';

  @override
  String get noMatchResult => 'No results';

  @override
  String get updateCancelled => 'Cancelled';

  @override
  String get updateDone => 'Update finished';

  @override
  String updateSummary(Object a, Object b, Object c, Object d) {
    return '$a: updated $b, skipped $c, failed $d';
  }

  @override
  String get deleteCacheKeepMeta => 'Clear cache (keep tags)';

  @override
  String get updateTags => 'Update tags';

  @override
  String get downloadUncachedTracks => 'Download uncached tracks';

  @override
  String get libraryTracksEmpty => 'No tracks yet';

  @override
  String get sourceUnbound => 'Source not linked';

  @override
  String downloadingPercent(Object p) {
    return 'Downloading $p%';
  }

  @override
  String get libraryEmptyGuide =>
      'No tracks yet: scan music in the File source, or download to add tracks.';

  @override
  String get libraryRefreshFailed => 'Could not refresh the music library';

  @override
  String get tagTitle => 'Title';

  @override
  String get tagArtist => 'Artist';

  @override
  String get tagAlbumArtist => 'Album artist';

  @override
  String get tagAlbum => 'Album';

  @override
  String get tagTrack => 'Track';

  @override
  String get tagDisc => 'Disc';

  @override
  String get tagYear => 'Year';

  @override
  String get tagGenre => 'Genre';

  @override
  String get tagDuration => 'Duration';

  @override
  String get tagBitrate => 'Bitrate';

  @override
  String get tagSampleRate => 'Sample rate';

  @override
  String get tagLanguage => 'Language';

  @override
  String get tagLyrics => 'Lyrics';

  @override
  String errShardKindMismatch(Object a, Object b) {
    return 'Shard kind mismatch: file header $a, META kind=$b';
  }

  @override
  String get errNotWdmmFile =>
      'Not a Webdav Media Manager file (missing WDMM marker)';

  @override
  String errAccountNotConnected(Object a) {
    return 'Account not connected: $a';
  }

  @override
  String errBigintOverflow(Object a) {
    return 'BigInt value exceeds $a bytes';
  }

  @override
  String errCloudAccountMissing(Object a) {
    return 'Source does not exist: $a';
  }

  @override
  String get errCloudWriteDisabled =>
      'Sources do not support upload or cloud write sync';

  @override
  String get errEnsureDirectoryUnsupported =>
      'This driver does not support directory creation';

  @override
  String get errContentRangeUnsupported =>
      'This driver does not support range reads';

  @override
  String get errContentStreamUnsupported =>
      'This driver does not support content stream reading';

  @override
  String get errUploadStreamUnsupported =>
      'This driver does not support upload';

  @override
  String get errDriverNotReady => 'Cloud driver is not available yet';

  @override
  String errDriverNotReadyInfo(Object a) {
    return 'Cloud driver is not available yet: $a';
  }

  @override
  String errDownloadSizeUnknown(Object a) {
    return 'Cannot determine the size of “$a”; download cancelled';
  }

  @override
  String get errNeteaseRsaKeyLength =>
      'Netease raw RSA key must be exactly 16 bytes';

  @override
  String get errContentTooLarge =>
      'The file is too large to load into memory; use streaming playback or download it instead.';

  @override
  String errStreamSizeUnknown(Object a) {
    return 'Cannot determine the size of “$a”; streaming is not supported yet';
  }

  @override
  String get errWebdavNotConfigured => 'WebDAV is not configured';

  @override
  String get errWebdavSourceNotConnected =>
      'WebDAV is not connected; cannot fetch source content';

  @override
  String errBaiduDirectLinkFailed(Object a) {
    return 'Failed to get the direct download link: $a';
  }

  @override
  String errBaiduRequestFailed(Object a) {
    return 'Baidu Netdisk request failed: $a';
  }

  @override
  String errBaiduRiskControl(Object a) {
    return '$a Baidu Netdisk risk control (a security policy was triggered; it usually clears automatically within minutes to hours). An invalid or unofficial refresh_token can also trigger this; make sure it was obtained via https://api.oplist.org/.';
  }

  @override
  String get errBaiduMissingRefreshToken =>
      'Baidu Netdisk is missing a refresh_token: fill in refresh_token in the account form (see the OpenList docs for the baidu_netdisk driver).';

  @override
  String errDriver123FileNotFound(Object a) {
    return '123 Cloud file not found: $a';
  }

  @override
  String errDriver123NetworkFailed(Object a) {
    return '[123Open] network request failed: $a';
  }

  @override
  String errDriver123RequestFailed(Object a) {
    return '123 Cloud request failed: $a';
  }

  @override
  String get errMissingRefreshToken =>
      '123 Cloud is missing refresh_token: please fill in refresh_token (see the OpenList official docs, 123_open driver page, for how to get one)';

  @override
  String get errMkdirRoot => 'Cannot create the root directory';

  @override
  String errRefreshOnlineFailed(Object a, Object b) {
    return 'Online API refresh failed (HTTP $a): $b. Make sure the refresh_token is a valid token obtained via https://api.oplist.org/.';
  }

  @override
  String errRefreshOnlineFailedNonJson(Object a) {
    return 'Online API refresh failed (HTTP $a): non-JSON response. Make sure the refresh_token is a valid token obtained via https://api.oplist.org/.';
  }

  @override
  String get errRootOp => 'Cannot perform this operation on the root directory';

  @override
  String get errOpen115MissingRefreshToken =>
      '115 Open requires a refresh_token';

  @override
  String errOpen115RefreshFailed(Object a) {
    return '115 Open token refresh failed ($a); make sure the refresh_token is valid.';
  }

  @override
  String errOpen115ApiError(Object a) {
    return '115 Open API error ($a)';
  }

  @override
  String errOpen115NetworkFailed(Object a) {
    return '115 Open network request failed ($a)';
  }

  @override
  String get errOpen115DownurlEmptyData =>
      '115 Open downurl returned no direct-link data (data is empty)';

  @override
  String get errOpen115DownurlEmptyUrl =>
      '115 Open downurl returned no usable direct link (url.url is empty)';

  @override
  String errOpen115MissingPickCode(Object a) {
    return '115 Open entry is missing pick_code; cannot get the direct link: $a';
  }

  @override
  String errOpen115TokenVerifyFailed(Object a) {
    return '115 Open token verification failed: $a. Make sure the access_token / refresh_token is valid.';
  }

  @override
  String errOpen115NetworkConnectFailed(Object a) {
    return '115 Open network connection failed ($a): proapi.115.com may be unreachable from this deployment environment (datacenter IPs may be blocked by 115); retry later or switch environments.';
  }

  @override
  String errOpen115DirectLinkFailed(Object a) {
    return 'Failed to get the 115 Open direct link: $a';
  }

  @override
  String errOpen115CopyRenameFailed(Object a) {
    return '115 Open copy finished but the copy was not found; cannot rename to $a';
  }

  @override
  String errOpen115FolderNotFound(Object a) {
    return '115 Open folder not found: $a';
  }

  @override
  String errOpen115FileNotFound(Object a) {
    return '115 Open file not found: $a';
  }

  @override
  String errAliyunEntryOrLinkFailed(Object a) {
    return 'Cannot get the entry or direct link: $a';
  }

  @override
  String get errAliyunMissingRefreshToken =>
      'Aliyundrive Open is missing a refresh_token: fill in refresh_token in the account form (see the OpenList docs for the aliyundrive_open driver).';

  @override
  String errAliyunNetworkFailed(Object a) {
    return '[AliyundriveOpen] network request failed $a';
  }

  @override
  String get errAliyunNoDirectLink =>
      '[AliyundriveOpen] getDownloadUrl returned no direct link (url / download_url are both empty)';

  @override
  String get errAliyunNoDriveId =>
      '[AliyundriveOpen] getDriveInfo returned no drive_id (resource / default / backup are all empty): make sure Aliyundrive is enabled for the account.';

  @override
  String errAliyunNonJson(Object a) {
    return 'Non-JSON response: $a';
  }

  @override
  String errAliyunRefreshAllFailed(Object a) {
    return '[AliyundriveOpen] All token refresh strategies failed. Check in order: 1) the refresh_token is valid and not expired; 2) api_url_address is reachable; 3) with direct OAuth, the client_id / client_secret are correct. Attempt log: $a';
  }

  @override
  String errTeraboxRedirectFailed(Object a) {
    return 'TeraBox direct-link redirect failed ($a)';
  }

  @override
  String errTeraboxRequestFailed(Object a) {
    return 'TeraBox request failed $a';
  }

  @override
  String get errTeraboxSignKeyEmpty =>
      'TeraBox signing failed: the sign3 key is empty (upstream /api/home/info returned no sign3)';

  @override
  String errNeteaseApiError(Object a) {
    return 'NetEase Cloud Music API error ($a)';
  }

  @override
  String get errNeteaseCookieRequired =>
      'The Cookie must contain both __csrf and MUSIC_U: log in to music.163.com on the web and copy the full Cookie from developer tools';

  @override
  String get errNeteaseCopyUnsupported =>
      'NetEase Cloud Music does not support copying (upstream driver does not implement this operation)';

  @override
  String errNeteaseFileNotFound(Object a) {
    return 'File not found: $a';
  }

  @override
  String errNeteaseLoginExpired(Object a) {
    return 'NetEase Cloud Music login state has expired ($a). The Cookie may be stale: log in again on the web and update the Cookie';
  }

  @override
  String get errNeteaseMkdirUnsupported =>
      'NetEase Cloud Music does not support creating folders (upstream driver does not implement this operation)';

  @override
  String get errNeteaseMoveUnsupported =>
      'NetEase Cloud Music does not support moving (upstream driver does not implement this operation)';

  @override
  String get errNeteaseNoSongLink =>
      'NetEase Cloud Music returned no play link (the song may be VIP-only, region-restricted, or no longer available)';

  @override
  String errNeteaseNonJson(Object a) {
    return 'NetEase Cloud Music returned a non-JSON response: $a';
  }

  @override
  String get errNeteaseRenameUnsupported =>
      'NetEase Cloud Music does not support renaming (upstream driver does not implement this operation)';

  @override
  String errNeteaseRequestFailed(Object a) {
    return 'NetEase Cloud Music request failed: $a';
  }

  @override
  String get errNeteaseRootDelete =>
      'NetEase Cloud Music does not support deleting the root directory';

  @override
  String errNeteaseUnexpectedStructure(Object a) {
    return 'NetEase Cloud Music returned an unexpected structure: $a';
  }

  @override
  String errNeteaseUnknownCrypto(Object a) {
    return 'Unknown crypto method: $a';
  }

  @override
  String errCryptBadCipherLength(Object a) {
    return 'crypt: invalid ciphertext length: $a';
  }

  @override
  String errCryptBlockDecryptFailed(Object a) {
    return 'crypt: failed to decrypt block $a (content corrupted or key mismatch)';
  }

  @override
  String errCryptBlockRangeDecryptFailed(Object a) {
    return 'crypt: failed to decrypt starting from block $a (content corrupted or key mismatch)';
  }

  @override
  String get errCryptDecryptFailed =>
      'crypt: failed to decrypt content (content corrupted or key mismatch)';

  @override
  String errCryptEarlyEof(Object a, Object b, Object c) {
    return 'crypt: content ended early (from block $a: expected $b bytes, got $c bytes)';
  }

  @override
  String errCryptInvalidConfig(Object a) {
    return 'crypt: invalid configuration: $a';
  }

  @override
  String errCryptLengthMismatch(Object a, Object b) {
    return 'crypt: content length mismatch (expected $a, got $b)';
  }

  @override
  String get errCryptNoDirectLinkAnymore =>
      'crypt: the source no longer provides a direct link; cannot continue decrypting';

  @override
  String get errCryptNoDirectLinkDecrypt =>
      'crypt: the source does not provide a direct link; cannot decrypt content';

  @override
  String get errCryptNoDirectLinkStream =>
      'crypt: the source does not provide a direct link; cannot download sequentially';

  @override
  String get errCryptNoHeader =>
      'crypt: incomplete content (file header could not be read)';

  @override
  String get errCryptNoResponseBody =>
      'crypt: sequential download received no response body';

  @override
  String get errCryptNoSourceName =>
      'crypt: no source account name saved; edit the account again and select a source account';

  @override
  String errCryptNotRcloneFile(Object a) {
    return 'Not a valid rclone encrypted file: $a';
  }

  @override
  String get errCryptSizeUnknown =>
      'Cannot determine the encrypted content size (the source provides no length and does not support Range)';

  @override
  String errCryptSourceMissing(Object a) {
    return 'crypt: the source account \"$a\" does not exist or has been deleted; add an account with the same name again to restore it';
  }

  @override
  String get driverNameBaidu => 'Baidu Netdisk';

  @override
  String get driverName123Open => '123 Cloud Drive (Open)';

  @override
  String get driverName115 => '115 Cloud Drive';

  @override
  String get driverNameAliyunOpen => 'Aliyun Drive (Open Platform)';

  @override
  String get driverNameNetease => 'NetEase Cloud Music';

  @override
  String get driverNameCrypt => 'Crypt encrypted folder';

  @override
  String errRefreshOnlineNon200(Object a) {
    return 'Online renewal API returned HTTP $a';
  }

  @override
  String get formLabelRenewApi => 'Online renewal URL';

  @override
  String get formHintRenewApiDefault =>
      'Uses the public service maintained by OpenList by default';

  @override
  String get formHintLocalRefreshDisabled =>
      'Local refresh is on (online renewal paused); switch it off to edit';

  @override
  String get formLabelLocalRefresh => 'Refresh tokens locally';

  @override
  String get formSubLocalRefreshBaidu =>
      'Off: refresh via the online renewal URL. On: refresh with your own Baidu app (Client ID / Secret); online renewal is paused';

  @override
  String get formSubLocalRefresh123 =>
      'Off: online renewal. On: refresh with your own 123 app (Client ID / Secret); online renewal is paused';

  @override
  String get formSubLocalRefreshAliyun =>
      'Off: poll the online renewal URL. On: refresh directly with your own Aliyun app (Client ID / Secret)';

  @override
  String formHintOpenListDoc(Object a) {
    return 'Required; see the OpenList docs ($a driver page) for how to get it';
  }

  @override
  String get formLabelRootId => 'Root folder ID';

  @override
  String formHintRootIdOpaque(Object a) {
    return 'Opaque id, defaults to $a (drive root); combined with the account remote path';
  }

  @override
  String get formHint115RefreshToken =>
      'Required; see the OpenList docs (115 Open driver page). 115 rotates it on every refresh and saves the rotated value automatically';

  @override
  String get formHint115RootId =>
      'Defaults to 0 (global root); a non-zero folder ID mounts the account under it';

  @override
  String get formLabelPageSize => 'Page size';

  @override
  String get formHintPageSize =>
      'Range 1-1150, default 200 (values beyond are clamped; 115 caps one call at 1150)';

  @override
  String get formLabelRateLimit => 'Rate limit (calls/s)';

  @override
  String get formHintRateLimit =>
      '0 (default) means unlimited; a positive value enforces at least 1/value seconds between API calls';

  @override
  String get formLabelDriveType => 'Drive type';

  @override
  String get formHintDriveType =>
      'Resource / default / backup drive, i.e. different drive_id values under one account';

  @override
  String get optionDriveResource => 'Resource drive';

  @override
  String get optionDriveDefault => 'Default drive';

  @override
  String get optionDriveBackup => 'Backup drive';

  @override
  String get formLabelDeleteMode => 'Delete mode';

  @override
  String get formHintDeleteMode =>
      'Trashed files can be recovered in Aliyun Drive; permanent delete cannot be undone';

  @override
  String get optionDeleteTrash => 'Move to trash';

  @override
  String get optionDeletePermanent => 'Delete permanently';

  @override
  String get formHintTeraboxCookie =>
      'Required; paste the TeraBox Cookie copied from the browser; re-paste when it expires';

  @override
  String get formLabelRootPath => 'Root folder path';

  @override
  String get formHintNeteaseCookie =>
      'Required; must contain __csrf and MUSIC_U. Sign in to music.163.com, then copy the full Cookie from the developer tools (see the OpenList netease_music driver docs)';

  @override
  String get formLabelSongLimit => 'Song limit';

  @override
  String formHintSongLimit(Object a) {
    return 'Default $a; the NetEase cloud-drive API lists up to this many per call';
  }

  @override
  String get formLabelSourceAccount => 'Source account';

  @override
  String get formHintSourceAccount =>
      'Choose an existing WebDAV or cloud-drive account as the encryption source';

  @override
  String get formLabelSourceDir => 'Source folder';

  @override
  String get formHintSourceDir =>
      'Folder under the source account browse root, default / (encrypted files live here)';

  @override
  String get formLabelFilenameEncoding => 'Filename encoding';

  @override
  String get formHintFilenameEncoding =>
      'Matches rclone filename_encoding (base32 / base64 / base32768)';

  @override
  String get formLabelEncryptedSuffix => 'Filename suffix';

  @override
  String get formHintEncryptedSuffix =>
      'Takes effect only when filename encryption is off (OpenList encrypted_suffix)';

  @override
  String get formLabelPassword => 'Password';

  @override
  String get formLabelSalt => 'Salt (optional)';

  @override
  String get formHintSalt =>
      'Leave empty to use the rclone built-in default salt; the same password + salt inter-operates with rclone / OpenList';

  @override
  String get formLabelFilenameEncryption => 'Filename encryption';

  @override
  String get optionCryptStandard => 'Standard (EME)';

  @override
  String get optionCryptObfuscate => 'Obfuscate';

  @override
  String get optionCryptOff => 'Off';

  @override
  String get formLabelDirNameEncryption => 'Folder-name encryption';

  @override
  String get formSubDirNameEncryption =>
      'OpenList keeps it off by default; when on, folder names are encrypted too';

  @override
  String get svcNoLocalCache => 'No local cache. Download it first.';

  @override
  String get svcCacheNotInitialized => 'CacheService is not initialized';

  @override
  String get svcBackupAccountMissingId =>
      'Backup account is missing an id; safe restore aborted';

  @override
  String get svcLocalFileUnavailable => 'Local file is unavailable';

  @override
  String get backupTooShort => 'Backup file is too short or corrupted';

  @override
  String backupNotEncrypted(Object magic) {
    return 'Not an encrypted backup (missing $magic header)';
  }

  @override
  String get backupCiphertextDamaged => 'Backup ciphertext is corrupted';

  @override
  String get vaultCiphertextDamaged => 'Credential ciphertext is corrupted';

  @override
  String get vaultNoteEncrypted =>
      'Password-like fields (including cloud driver tokens) are encrypted with AES-256-GCM; other fields are stored in plain text.';

  @override
  String get vaultNotePlain => 'Password-like fields are stored in plain text.';

  @override
  String get mediaArtistWebdav => 'WebDAV streaming';

  @override
  String ntfProbeHint(Object channel) {
    return ' | If still no notification: Settings→Apps→Webdav Media Manager→Battery=Unrestricted; Notifications=Allowed (incl. lock screen/floating); do not disable the \"$channel\" channel';
  }

  @override
  String get ntfProbeRunning => 'running';

  @override
  String get ntfProbeNone => 'none';

  @override
  String get ntfProbeActive => 'active';

  @override
  String get ntfProbeInactive => 'inactive';

  @override
  String get ntfProbePosted => 'posted';

  @override
  String get ntfProbeNotPosted => 'not posted';

  @override
  String get ntfProbeChanMissing => '(not created)';

  @override
  String get ntfProbeChanBlocked => '(disabled)';

  @override
  String ntfProbeReport(
    Object chanState,
    Object channel,
    Object device,
    Object hint,
    Object importance,
    Object perm,
    Object posted,
    Object session,
    Object sessions,
    Object svc,
  ) {
    return 'service=$svc session=$session notification=$posted system switch=$perm channel=$channel$chanState importance=$importance app sessions=$sessions device=$device$hint';
  }

  @override
  String ntfProbeReturn(Object raw) {
    return 'Probe returned: $raw';
  }

  @override
  String get ntfProbeChannelUnavailable =>
      'Native probe channel unavailable (full APK required)';

  @override
  String ntfProbeFailed(Object message) {
    return 'Probe failed: $message';
  }

  @override
  String ntfForceNoAudio(Object error, Object probe) {
    return 'No local audio available. Play a song first, then tap Test.\n$probe$error';
  }

  @override
  String ntfForcePlayed(
    Object error,
    Object probe,
    Object state,
    Object title,
  ) {
    return 'Force-played \"$title\" playing=$state\n$probe$error\nCheck the notification shade / media control center.';
  }

  @override
  String ntfAsyncError(Object error) {
    return '\n⚠ audio_service bridge error: $error';
  }

  @override
  String get phArtist => 'Artist';

  @override
  String get phTitle => 'Title';

  @override
  String get phAlbum => 'Album';

  @override
  String get phAlbumArtist => 'Album artist';

  @override
  String get phTrack => 'Track number';

  @override
  String get phYear => 'Year';

  @override
  String get phGenre => 'Genre';

  @override
  String get phFileName => 'Original file name';

  @override
  String get videoStreamingHint =>
      'Video streams directly without downloading locally.';

  @override
  String get videoHardwareDecoding => 'Hardware decoding';

  @override
  String get videoHardwareDecodingHint =>
      'Software decoding may be more stable on some devices.';

  @override
  String get videoScanSubdirsHint =>
      'When on, the video playlist includes subfolders (see depth below); when off, only the current folder. Independent from music playlist and scrape settings.';

  @override
  String get videoBufferSize => 'Buffer size';

  @override
  String get videoBufferInput => 'Buffer (MB)';

  @override
  String get videoGestures => 'Gestures';

  @override
  String get videoGestureLeftDoubleTap => 'Double-tap left';

  @override
  String get videoGestureRightDoubleTap => 'Double-tap right';

  @override
  String get videoGestureLongPress => 'Long press';

  @override
  String get videoLongPressRate => 'Temporary long-press speed';

  @override
  String get videoDefaultRate => 'Default playback speed';

  @override
  String get videoSubtitles => 'Subtitles';

  @override
  String get videoSubtitleHint =>
      'When shown, subtitles appear above the controls; when hidden, they sit at the bottom.';

  @override
  String get videoSubtitleSize => 'Subtitle size';

  @override
  String get videoPlaybackBehavior => 'Playback behavior';

  @override
  String get videoBackgroundPlayback => 'Background playback';

  @override
  String get videoBackgroundPlaybackHint =>
      'Continue playing audio after leaving the player';

  @override
  String get videoPip => 'Picture-in-picture';

  @override
  String get videoPipHint =>
      'Show a picture-in-picture button in the player controls (Android 8+)';

  @override
  String get videoBufferSaved =>
      'Buffer size saved; it takes effect on the next playback.';

  @override
  String videoBufferCurrent(Object current, Object max, Object min) {
    return 'Current $current MB (range $min–$max MB)';
  }

  @override
  String videoLongPressCurrent(Object rate) {
    return 'Hold to speed up to $rate×, release to restore';
  }

  @override
  String videoDefaultRateCurrent(Object max, Object min, Object rate) {
    return 'Current $rate× (range $min×–$max×)';
  }

  @override
  String videoSubtitleSizeCurrent(Object max, Object min, Object size) {
    return 'Current $size sp (range $min–$max sp)';
  }

  @override
  String get accountsSubtitle => 'Manage multiple server accounts';

  @override
  String get localProxyTitle => 'Local proxy';

  @override
  String get localProxySubtitle => 'Byte cache used by proxied video playback';

  @override
  String get localProxyDirectVideo => 'Proxy direct-link video playback';

  @override
  String get localProxyDirectVideoHint =>
      'When on, videos from direct-link drivers are read through the local proxy (1 MiB blocks + byte cache), which smooths seeks on remote sources. Off by default; direct playback costs less CPU and memory.';

  @override
  String get localProxyCacheSize => 'Cache size';

  @override
  String get localProxyCacheHint =>
      'One process-wide cache is shared by every account and video, evicted in 1 MiB blocks (LRU). Larger sizes reduce refetches after a seek; smaller sizes save memory.';

  @override
  String localProxyCacheCurrent(Object current, Object max, Object min) {
    return 'Currently $current MB (range $min–$max MB)';
  }

  @override
  String localProxyUsage(Object budget, Object used) {
    return 'In use: $used / $budget';
  }

  @override
  String get localProxyClear => 'Clear cache';

  @override
  String get localProxyCleared => 'Local proxy cache cleared';

  @override
  String get localProxySaved => 'Cache size saved and applied immediately';

  @override
  String get audioStreamingSubtitle =>
      'Prefetch window, sidecar covers, subdirectory scan';

  @override
  String get fileTypesManage => 'File extension management';

  @override
  String get fileTypesManageSubtitle =>
      'Music / video / image / CUE extensions and default actions';

  @override
  String get coverThumbSize => 'Cover thumbnail size';

  @override
  String get coverThumbHint =>
      'New covers use this edge length; existing covers must be regenerated.';

  @override
  String get coverSize => 'Edge (px)';

  @override
  String get cacheCleanup => 'Cache cleanup';

  @override
  String get cacheCleanupHint =>
      'Only audio cache is cleared; playback/downloads, tags, and covers are unaffected.';

  @override
  String get currentCacheUsage => 'Current cache usage';

  @override
  String get calculating => 'Calculating…';

  @override
  String get unknown => 'Unknown';

  @override
  String get refresh => 'Refresh';

  @override
  String get customRetentionHint => 'Custom retention (at least 1 hour)';

  @override
  String get days => 'days';

  @override
  String get hours => 'hours';

  @override
  String get autoCleanupDisabled =>
      'Automatic cleanup is off; use the button below to clear manually.';

  @override
  String get clearAudioCache => 'Clear audio cache';

  @override
  String get shareRenameHint => 'Rename shared filenames using tags.';

  @override
  String get shareRenameTitle => 'Rename shares using tags';

  @override
  String get shareRenameSubtitle =>
      'Enabled by default; individual filenames can still be changed';

  @override
  String get renameTemplate => 'Rename template';

  @override
  String get syncSettings => 'Sync and backup settings';

  @override
  String get shareRenameTemplate => 'Share rename template';

  @override
  String get videoPrevious => 'Previous video';

  @override
  String get videoNext => 'Next video';

  @override
  String get videoLockScreen => 'Lock screen';

  @override
  String get videoOrientation => 'Switch orientation';

  @override
  String get videoLockHint =>
      'Hide controls and gestures; long-press to unlock';

  @override
  String get videoOrientationLock => 'Lock orientation';

  @override
  String get videoOrientationLockHint =>
      'Keep the current landscape/portrait orientation';

  @override
  String get videoExitConfirm => 'Confirm when exiting';

  @override
  String get videoExitConfirmHint => 'Confirm before returning';

  @override
  String get videoGestureSettingsHint =>
      'Double-tap / long-press actions and hold speed';

  @override
  String cacheCleared(Object count, Object libraryCount) {
    return 'Cleared $count cache files ($libraryCount metadata entries retained)';
  }

  @override
  String get tagRefreshStarted =>
      'Updating tags for cached tracks in the background';

  @override
  String tagRefreshCompleted(Object failed, Object skipped, Object updated) {
    return 'Tag update complete: $updated updated, $skipped skipped, $failed failed';
  }

  @override
  String get notificationEnabled =>
      'Notifications enabled; media controls will appear during playback';

  @override
  String get notificationOpenSettings =>
      'Allow notifications in system settings, then return to the app';

  @override
  String get notificationOpenSettingsFailed =>
      'Could not open system settings; allow notifications manually';

  @override
  String get notificationGranted => 'Notification permission granted';

  @override
  String get notificationDenied =>
      'Notification permission denied; media controls may be unavailable';

  @override
  String retentionDaysHours(Object days, Object hours) {
    return 'Current: keep audio not accessed for ${days}d ${hours}h';
  }

  @override
  String retentionDays(Object days) {
    return 'Current: keep audio not accessed for ${days}d';
  }

  @override
  String retentionHours(Object hours) {
    return 'Current: keep audio not accessed for ${hours}h';
  }

  @override
  String get notificationChecking => 'Checking…';

  @override
  String get notificationStatusAllowed =>
      'Allowed; media controls appear during playback';

  @override
  String get notificationChannelBlocked =>
      'The music channel is blocked; tap to open system settings';

  @override
  String get notificationStatusDenied => 'Denied; tap to open system settings';

  @override
  String get notificationChannelMissing =>
      'Music channel not created; play once or refresh to retry';

  @override
  String get notificationNotGranted => 'Not granted; tap to request permission';

  @override
  String get hintsAndNotifications => 'Hints and notifications';

  @override
  String get hintsSubtitle =>
      'Only one bottom hint is shown at a time; tap “Got it” to dismiss.';

  @override
  String get hintDuration => 'Hint duration';

  @override
  String get downloadNotifications => 'Task queue system notifications';

  @override
  String get downloadNotificationsHint =>
      'Sync progress and results appear in notifications';

  @override
  String get sendTestNotification => 'Send test notification';

  @override
  String get sendTestNotificationHint =>
      'Send one progress and one completion notification to diagnose blocking';

  @override
  String get testNotificationSent =>
      'Test notifications sent (one progress and one completion)';

  @override
  String testNotificationFailed(Object error) {
    return 'Test notification failed: $error';
  }

  @override
  String get confirmCloseVideo => 'Close this video?';

  @override
  String get webdavNotConnectedPlay => 'WebDAV is not connected; cannot play';

  @override
  String get videoQueueEmpty => 'There is no play queue';

  @override
  String get pipUnsupported => 'Picture-in-picture is not supported';

  @override
  String videoPlayFailed(Object error) {
    return 'Playback failed: $error';
  }

  @override
  String get scanningFolder => 'Scanning folder…';

  @override
  String get buffering => 'Buffering…';

  @override
  String get opening => 'Opening';

  @override
  String get downloadKeepAlive => 'Keep downloads alive in background';

  @override
  String get downloadKeepAliveHint =>
      'While this is on, a download notification stays in the shade for the whole transfer (required by the system), even if download notifications are turned off.';

  @override
  String get streamingSection => 'Streaming';

  @override
  String get imageViewer => 'Image viewer';

  @override
  String get imageViewerSubtitle => 'Slideshow, fit, and prefetch';

  @override
  String get imageSlideshow => 'Slideshow';

  @override
  String get imageTapDeadZone => 'Top/Bottom Dead Zone';

  @override
  String get imageTapDeadZoneHint =>
      'Taps in the top and bottom fraction of the screen are ignored. Left and right have no dead zone.';

  @override
  String get imageTapHorizDead => 'Left/Right Dead Zone';

  @override
  String get imageTapHorizDeadHint =>
      'Taps in the left and right edge strips are ignored.';

  @override
  String get imageTapCenterSize => 'Center Zone Width';

  @override
  String get imageTapCenterSizeHint =>
      'Width of the center tap zone that opens settings.';

  @override
  String get imageSlideshowHint =>
      'Advance automatically. Turning a page by hand restarts the timer and does not turn this off.';

  @override
  String get imageSlideshowInterval => 'Interval';

  @override
  String imageSlideshowSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get imageSlideshowLoop => 'Loop';

  @override
  String get imageSlideshowLoopHint =>
      'After the last image, return to the first';

  @override
  String get imageFit => 'Fit';

  @override
  String get imageFitContain => 'Contain';

  @override
  String get imageFitCover => 'Cover';

  @override
  String get imagePageTurn => 'Page turn';

  @override
  String get imagePageTurnHint =>
      'Which edge advances to the next page. Used by the image viewer and as the default for manga without a per-manga override.';

  @override
  String get imagePageTurnGlobal => 'Global page turn';

  @override
  String get imagePageTurnManga => 'This manga';

  @override
  String get imagePageTurnFollowGlobal => 'Global';

  @override
  String get imagePageTurnLtr => 'Left → right';

  @override
  String get imagePageTurnRtl => 'Right → left';

  @override
  String get imagePrefetchCount => 'Prefetch count';

  @override
  String get imagePrefetchHint =>
      'Prefetch this many images before and after the current one (1–20). Default 1 each side.';

  @override
  String get imageScanSubdirs => 'Scan subdirectories';

  @override
  String get imageScanMaxDepth => 'Scan depth';

  @override
  String get imageScanMaxDepthHint =>
      'Default 1. 0 means images in the current folder only.';

  @override
  String get imageScanSubdirsHint =>
      'Off by default. When on, the album also includes images in subfolders. Scanning can be slow.';

  @override
  String get actionViewImage => 'View image';

  @override
  String get actionShortViewImage => 'View';

  @override
  String get fileCatImage => 'Image files';

  @override
  String get catImageFile => 'image file';

  @override
  String get netImage => 'Image';

  @override
  String get imageViewerEmpty => 'No images to view in this folder';

  @override
  String imageLoadFailed(Object error) {
    return 'Could not load this image: $error';
  }

  @override
  String get imageViewerRetry => 'Retry';

  @override
  String get imageViewerGestureHint =>
      'Tap sides to turn pages, center for options; or swipe';

  @override
  String imageViewerCount(Object index, Object total) {
    return '$index / $total';
  }

  @override
  String get imageViewerPrevious => 'Previous';

  @override
  String get imageViewerNext => 'Next';

  @override
  String get imageViewerOpenSettings => 'Image settings';

  @override
  String get imageScanningSubdirs => 'Scanning subdirectories…';

  @override
  String get settingsMisc => 'Appearance and interaction';

  @override
  String get settingsThumbnails => 'Thumbnails';

  @override
  String get settingsThumbnailsSubtitle =>
      'Set thumbnail size for newly generated covers; existing images stay unchanged';

  @override
  String get settingsShareSubtitle =>
      'Set the naming rule used when sharing files';

  @override
  String get downloadNomedia => 'Exclude from media scan';

  @override
  String get downloadNomediaSubtitle =>
      'When on, writes .nomedia into the download folder so the media scanner skips it. When off, deletes that file.';

  @override
  String get downloadNomediaAlreadyPresent =>
      'The download folder already has .nomedia; kept as an external change.';

  @override
  String get downloadNomediaAlreadyAbsent =>
      'The download folder already has no .nomedia; kept as an external change.';

  @override
  String get actionShortGallery => 'Gallery';

  @override
  String get netDownloadToGalleryPictures =>
      'Save to Pictures/WebdavMediaManager';

  @override
  String get videoAutoSidecar => 'Load sidecars from the same folder';

  @override
  String get videoAutoSidecarHint =>
      'Match same-name subtitles in the video\'s own folder. A manual import for this episode wins.';

  @override
  String get videoSubtitleSubdir => 'Also scan a subdirectory';

  @override
  String get videoSubtitleSubdirHint =>
      'When on, also list one extra folder under the video\'s own parent. Off by default.';

  @override
  String get videoSubtitleSubdirEmpty =>
      'Leave empty to skip. One folder name only, for example sub.';

  @override
  String get videoSubtitleSubdirName => 'Subdirectory name';

  @override
  String get videoSubtitleSubdirInvalid =>
      'The subdirectory must be a single folder name';

  @override
  String get videoSubtitlePick => 'Subtitles';

  @override
  String get videoSubtitleOff => 'Off';

  @override
  String get videoSubtitleNone => 'No subtitles';

  @override
  String get videoSubtitleExternal => 'External subtitle';

  @override
  String get videoSubtitleEncoding => 'Subtitle encoding';

  @override
  String get videoSubtitleEncodingHint =>
      'A manual encoding applies only to external and imported text subtitles for this playback.';

  @override
  String get videoSubtitleEncodingAuto => 'Detect';

  @override
  String get videoSubtitleImportRemote => 'Import from this account';

  @override
  String get videoSubtitleImportLocal => 'Import a local file';

  @override
  String get videoSubtitleBinarySkipped =>
      'This subtitle is not text and was skipped';

  @override
  String get videoSubtitleUnsupported =>
      'Only srt, ass, ssa, vtt, and sub are supported';

  @override
  String get videoSubtitleLoadFailed => 'Could not load the subtitle';

  @override
  String notificationDiagnosticAllowed(Object channel, Object status) {
    return 'Notifications: allowed | Channel \"$channel\": $status';
  }

  @override
  String notificationDiagnosticDenied(Object channel, Object status) {
    return 'Notifications: not allowed | Channel \"$channel\": $status';
  }

  @override
  String get openSystemSettings => 'Open system settings';

  @override
  String get requestNotificationPermission => 'Request notification permission';

  @override
  String get settingsSyncSharedPath =>
      'Credentials, playlists, the library, and backups share one remote path:';

  @override
  String get settingsPlaybackFooter =>
      'Music downloads before playback; video streams directly. App updates contact the network only when you check manually.';

  @override
  String get shareRenamePlaceholderList =>
      'Placeholders: {artist} {title} {album} {albumArtist} {track} {year} {genre} {fileName}';

  @override
  String coverThumbSizeCurrent(Object px) {
    return 'Current: $px×$px';
  }

  @override
  String videoPlaybackError(Object error) {
    return 'Playback error: $error';
  }

  @override
  String videoSwitchFailed(Object error) {
    return 'Couldn\'t switch video: $error';
  }

  @override
  String get videoEndStillScanning =>
      'End of the list (still scanning the folder…)';

  @override
  String get videoAlreadyLast => 'This is the last video';

  @override
  String get videoPlayFromStart => 'Play from the start';

  @override
  String get videoAtFirstStillScanning =>
      'This is the first video (still scanning the folder…)';

  @override
  String get videoAlreadyFirst => 'This is the first video';

  @override
  String get videoLongPressToUnlock => 'Long-press to unlock';

  @override
  String get videoQueueScanning => 'Scanning…';

  @override
  String get videoPlaybackSpeed => 'Playback speed';

  @override
  String videoLongPressPictureHint(Object rate) {
    return 'Long-press the picture to temporarily speed up (currently $rate×; change it in Video playback settings).';
  }

  @override
  String get videoGestureSettingsTitle => 'Gesture settings';

  @override
  String get videoGestureBasicHint =>
      'Tap to show or hide controls. Double-tap the center to play or pause.';

  @override
  String get videoHoldReleaseHint => 'Hold to speed up, release to restore.';

  @override
  String get subtitleDefault => 'Default';

  @override
  String subtitleEmbedded(Object language) {
    return '[Embedded] $language';
  }

  @override
  String get taskErrNetDns => 'Network error: DNS';

  @override
  String get taskErrNetTimeout => 'Network error: timeout';

  @override
  String get taskErrNetUnreachable => 'Network error: unreachable';

  @override
  String get taskErrNetConnection => 'Network error: connection failed';

  @override
  String get taskErrCloudUnauthorized => 'Cloud unauthorized';

  @override
  String get taskErrCloudForbidden => 'Cloud permission denied';

  @override
  String get taskErrCloudNotFound => 'Cloud file not found';

  @override
  String get taskErrCloudServer => 'Cloud server error';

  @override
  String get taskErrCloudHttp => 'Cloud request failed';

  @override
  String get taskErrUnknown => 'Other error';

  @override
  String taskErrRetryExhausted(String reason) {
    return 'Retries exhausted · $reason';
  }

  @override
  String get taskErrSourceUnbound => 'Source drive unbound';

  @override
  String get taskErrQueueSchemaDrift => 'Queue database needs upgrade';

  @override
  String get taskErrDetailTitle => 'Error details';

  @override
  String get taskErrViewDetail => 'Details';

  @override
  String get taskErrLongPressHint => 'Long-press for full error';

  @override
  String get taskQueue => 'Task queue';

  @override
  String get noTaskQueueItems => 'No tasks';

  @override
  String get taskKindDownload => 'Download';

  @override
  String get taskKindScan => 'Scan';

  @override
  String get taskKindRetagCloud => 'Retag (cloud)';

  @override
  String get taskKindRetagLocal => 'Retag (local)';

  @override
  String taskProgressUnits(int done, int total) {
    return '$done / $total';
  }

  @override
  String get playlistMaxDepth => 'Max subdirectory depth';

  @override
  String get playlistMaxDepthHint =>
      '0 = current folder only; 1 = one level below (default). Range 0–20.';

  @override
  String get playlistMaxDepthInput => 'Depth';

  @override
  String get mediaScanSection => 'Scrape';

  @override
  String get mediaScanSectionHint => 'Recursion and max depth';

  @override
  String get mediaScanRecursive => 'Scan subdirectories when scraping';

  @override
  String get mediaScanRecursiveHint =>
      'Default on. When off, scrape only the selected folder.';

  @override
  String get mediaScanMaxDepth => 'Scrape max depth';

  @override
  String get mediaScanMaxDepthHint =>
      'Default 1. Independent from playlist depth.';

  @override
  String get lyricsSourceEmbedded => 'Embedded lyrics';

  @override
  String get trackStateStreamable => 'Streamable';

  @override
  String get trackStateRemoteMissing => 'Missing on cloud';

  @override
  String get remoteMissingRetrying => 'Retrying remote…';

  @override
  String get remoteMissingTitle => 'File missing on cloud';

  @override
  String get remoteMissingBody =>
      'Still not found. Delete the library row, or redirect to a new remote path?';

  @override
  String get remoteMissingRedirect => 'Redirect';

  @override
  String get actionStreamMusicOnce => 'Stream';

  @override
  String get select => 'Select';

  @override
  String get mediaScanAction => 'Scan into library';

  @override
  String get mediaScanCounting => 'Listing paths…';

  @override
  String get mediaScanConfirmTitle => 'Confirm scrape';

  @override
  String mediaScanConfirmBody(int count) {
    return 'Scrape $count items?';
  }

  @override
  String get mediaScanStart => 'Start scrape';

  @override
  String get mediaScanNothingNew => 'No new paths to ingest';

  @override
  String mediaScanQueued(int count) {
    return 'Queued $count scrape tasks';
  }

  @override
  String get mediaLibrarySettings => 'Music library';

  @override
  String get mediaLibrarySettingsHint =>
      'Configure how music opens, prefetches, caches, and reads tags';

  @override
  String get musicDefaultOpen => 'Default open';

  @override
  String get musicDefaultOpenHint =>
      'File source, media library, and playlists: cache play or stream play';

  @override
  String get musicDefaultCache => 'Cache play';

  @override
  String get musicDefaultStream => 'Stream play';

  @override
  String get musicDefaultInExtensionsHint =>
      'Moved to Settings → Media library → Music library.';

  @override
  String get refreshTagsFromLocal => 'Update tags from local';

  @override
  String get refreshTagsFromLocalHint => 'Read tags from cached audio';

  @override
  String get refreshTagsFromCloud =>
      'Refresh all music metadata from the cloud';

  @override
  String get refreshTagsFromCloudHint => 'Re-read every track in a single task';

  @override
  String get taskKindCoverRefresh => 'Cover refresh (cloud)';

  @override
  String get refreshCoversFromCloud => 'Recover covers from the cloud';

  @override
  String get refreshCoversFromCloudHint =>
      'Refresh music metadata whose cover is missing';

  @override
  String get coverRefreshQueued => 'Cover recovery queued';

  @override
  String get retagAllQueued => 'Queued: refresh all music metadata';

  @override
  String get destroyTracksAction => 'Destroy selected tracks';

  @override
  String get taskKindMatchRemote => 'Match remote';

  @override
  String get matchRemoteTitle => 'Match remote';

  @override
  String get matchRemoteHint =>
      'Probe cloud existence; mark missing with a red dot';

  @override
  String get matchRemoteQueued => 'Match-remote task queued';

  @override
  String get destroyLibraryConfirm => 'Destroy entire music library';

  @override
  String get netScanMusic => 'Scan music';

  @override
  String get netScanMusicDesc => 'Scrape music and CUE in this folder';

  @override
  String get mediaLibrarySection => 'Media library';

  @override
  String get libMenuStream => 'Stream';

  @override
  String get libMenuCache => 'Cache';

  @override
  String get libMenuClear => 'Clear';

  @override
  String get updateTagsFromCache => 'Update tags from cache';

  @override
  String get updateTagsFromCloud => 'Update tags from cloud';

  @override
  String get musicCacheMaxCapacity => 'Cache size limit';

  @override
  String get musicCacheMaxCapacityHint =>
      'When over the limit, least-recently used files are removed; the track being played is kept. 0 means no limit.';

  @override
  String get musicCacheMaxMb => 'Limit (MB)';

  @override
  String get musicCacheUnlimited => 'Unlimited';

  @override
  String taskGroupCount(int count) {
    return '$count items';
  }

  @override
  String get taskGroupMembers => 'Task details';

  @override
  String get prefetchSection => 'Prefetch and covers';

  @override
  String get prefetchSectionHint =>
      'Stream play writes temporary prefetch; cache play uses the same window for background caching.';

  @override
  String get audioPlaylistSection => 'File source play queue';

  @override
  String get waitingForCache => 'Caching…';

  @override
  String get libraryManageMode => 'Library management';

  @override
  String get libraryManageModeHint =>
      'Manual mode changes the library only when you act; auto backfill can scrape bound network roots incrementally.';

  @override
  String get libraryModeManual => 'Manual';

  @override
  String get libraryModeManualHint =>
      'The library changes only from your actions; no auto scrape on open.';

  @override
  String get libraryModeAuto => 'Auto backfill';

  @override
  String get libraryModeAutoHint =>
      'Default. On play, always shallow-scrape the current track folder for missing library rows; optional bound-root filter. Download still follows play mode only.';

  @override
  String get libraryBackfillBindRoots => 'Bound paths';

  @override
  String get libraryBackfillBindRootsHint =>
      'Off: always scrape the playing track’s parent folder. On: scrape only if the track remote path matches a bound root prefix below.';

  @override
  String get libraryBackfillRoots => 'Bound network roots';

  @override
  String get libraryBackfillRootsHint =>
      'With Bound paths on, play-triggered scrape runs only for these root prefixes; File source “Scan music” stays available anytime.';

  @override
  String get libraryBackfillAddRoot => 'Add root path';

  @override
  String get libraryBackfillNeedAccount => 'Add a source first';

  @override
  String get libraryBackfillPickAccount => 'Choose account';

  @override
  String get libraryBackfillPickFolder => 'Choose root folder';

  @override
  String get tabFolders => 'Folders';

  @override
  String get myFolders => 'My folders';

  @override
  String get newFolderDefaultName => 'New folder';

  @override
  String get folderEmptyHint =>
      'This folder is empty. Create a subfolder, or add albums, artists, or tracks.';

  @override
  String get folderAddAlbums => 'Music / Albums';

  @override
  String get folderAddArtists => 'Music / Artists';

  @override
  String get folderAddTracks => 'Music / Tracks';

  @override
  String get folderAddGenres => 'Music / Genres';

  @override
  String folderItemsAdded(int count) {
    return 'Added $count items';
  }

  @override
  String get folderRefMissing => 'Not in the library';

  @override
  String folderDeleteConfirm(String name) {
    return 'Delete folder \"$name\" and everything inside?';
  }

  @override
  String get folderPickerExcluded => 'This location cannot be selected';

  @override
  String get folderViewMode => 'View';

  @override
  String get folderViewList => 'List';

  @override
  String folderViewGridColumns(int count) {
    return '$count columns';
  }

  @override
  String get folderAddMenu => 'Add';

  @override
  String folderTrackNumber(int number) {
    return '$number';
  }

  @override
  String get folderTrackNumberUnknown => '';

  @override
  String folderDiscNumber(int number) {
    return '$number';
  }

  @override
  String get folderTypeAlbum => 'Music / Albums';

  @override
  String get folderTypeArtist => 'Music / Artists';

  @override
  String get folderTypeGenre => 'Genre';

  @override
  String get folderTypeTrack => 'Music / Tracks';

  @override
  String get folderDeleteSelected => 'Delete selected';

  @override
  String get folderSelectMore => 'More';

  @override
  String get taskGroupDeleteAll => 'Delete all';

  @override
  String get librarySectionMusic => 'Music';

  @override
  String get librarySectionFolders => 'Folders';

  @override
  String get mangaLibrary => 'Manga library';

  @override
  String get mangaTabSeries => 'Series';

  @override
  String get mangaTabManga => 'Manga';

  @override
  String get mangaTabAuthor => 'Author';

  @override
  String get mangaLibraryEmptyGuide =>
      'Scan a folder or comic file from the network library to browse here.';

  @override
  String mangaSeriesCount(int count) {
    return '$count manga';
  }

  @override
  String mangaReadProgress(Object current, Object total) {
    return '$current/$total';
  }

  @override
  String mangaPageCount(int count) {
    return '$count pages';
  }

  @override
  String get mangaPagesNotReady =>
      'No page list yet. Image folders get one after scanning; archives will follow later.';

  @override
  String get mangaAddComic => 'Add to manga library';

  @override
  String get mangaConfirmTitle => 'Confirm manga info';

  @override
  String get mangaFieldTitle => 'Title';

  @override
  String get mangaFieldAuthor => 'Author';

  @override
  String get mangaFieldSeries => 'Series (optional)';

  @override
  String get mangaIngestDone => 'Added to manga library';

  @override
  String get mangaNoImagesInFolder => 'No recognizable images in this folder';

  @override
  String get mangaConfirmSave => 'Create';

  @override
  String get mangaScanComics => 'Scan comic files';

  @override
  String get mangaScanComicsDesc =>
      'Recursively find comic files under this folder and add them (no download)';

  @override
  String get mangaCreateMerged => 'Create one manga from images';

  @override
  String get mangaCreateMergedDesc =>
      'Build one manga from images in this folder and subfolders (no download)';

  @override
  String get mangaCreatePerDir => 'Create manga per folder';

  @override
  String get mangaCreatePerDirDesc =>
      'Each image folder becomes its own manga; title is the folder name (no download)';

  @override
  String mangaBatchIngestDone(int count) {
    return 'Added $count manga';
  }

  @override
  String get mangaNoComicsInFolder =>
      'No recognizable comic files in this folder';

  @override
  String get mangaBatchSetSeries => 'Set series for selected';

  @override
  String get mangaBatchSetSeriesTitle => 'Assign series';

  @override
  String get mangaBatchSetSeriesHint =>
      'Enter a series name; an existing match is reused';

  @override
  String get mangaPickSeries => 'Pick an existing series';

  @override
  String mangaBatchSetSeriesDone(int count) {
    return 'Updated series for $count manga';
  }

  @override
  String get mangaSelectNone => 'Select manga first';

  @override
  String get mangaClearSeries => 'Clear series';

  @override
  String get mangaLibrarySettingsSection => 'Manga library';

  @override
  String get mangaLibrarySettingsHint =>
      'Configure scanning, book creation, cache, and reading';

  @override
  String get mangaScanSubdirs => 'Include subfolders when scanning comics';

  @override
  String get mangaScanSubdirsHint =>
      'On by default. Off = only comic files in the selected folder';

  @override
  String get mangaScanMaxDepth => 'Scan max depth';

  @override
  String get mangaScanMaxDepthHint => 'Default 1';

  @override
  String get mangaCreateSubdirs =>
      'Include subfolders when creating from images';

  @override
  String get mangaCreateSubdirsHint =>
      'On by default. Off = merge / per-folder create only use this folder’s images';

  @override
  String get mangaCreateMaxDepth => 'Create max depth';

  @override
  String get mangaCreateMaxDepthHint => 'Default 1';

  @override
  String get mangaCoverThumbSizeSection => 'Cover thumbnail size';

  @override
  String get mangaCoverThumbSizeHint =>
      'Size when saving a cover. New covers only; existing ones need regeneration.';

  @override
  String get mangaCoverThumb500 => '500×500';

  @override
  String get mangaCoverThumbCustom => 'Custom';

  @override
  String get mangaCoverThumbKeepOriginal => 'Keep original';

  @override
  String mangaCoverThumbSizeCurrent(Object px) {
    return 'Current: \$$px px';
  }

  @override
  String get imageViewerControls => 'Viewer options';

  @override
  String get imageViewerMoreSettings => 'More settings';

  @override
  String get mangaSetPageAsCover => 'Set current page as cover';

  @override
  String get mangaSetPageAsCoverTitle => 'Set as cover?';

  @override
  String get mangaSetPageAsCoverBody =>
      'The current page becomes this manga\'s cover and replaces the existing one.';

  @override
  String get mangaSetPageAsCoverConfirm => 'Set as cover';

  @override
  String get mangaSetPageAsCoverWorking => 'Setting cover';

  @override
  String get mangaSetPageAsCoverWorkingBody =>
      'Reading the current page and building the cover. You can cancel.';

  @override
  String get mangaSetPageAsCoverDone => 'Current page is now the cover';

  @override
  String get mangaSetPageAsCoverFailed => 'Couldn\'t set the cover';

  @override
  String get mangaReaderUnsupported => 'This format cannot be read in-app yet';

  @override
  String get mangaReaderPreparing => 'Preparing pages…';

  @override
  String get mangaReaderUnboundSource => 'Source drive is not bound';

  @override
  String get mangaUnspecifiedSeries => 'Unspecified series';

  @override
  String get mangaEditMetadata => 'Edit metadata';

  @override
  String get mangaEditSeries => 'Edit series';

  @override
  String get mangaRenameAuthor => 'Rename author';

  @override
  String get mangaRenameAuthorHint =>
      'Updates every manga with this author name';

  @override
  String get mangaCacheAction => 'Cache full file';

  @override
  String get mangaClearCache => 'Clear cache';

  @override
  String get mangaCached => 'Cached';

  @override
  String get mangaRangeUnsupportedTitle => 'Cannot stream';

  @override
  String get mangaRangeUnsupportedBody =>
      'This server does not support ranged reads. Cache the full file locally first.';

  @override
  String get mangaRangeUnsupportedCache => 'Cache full file and read';

  @override
  String get mangaViewMode => 'View';

  @override
  String get taskKindMangaScrape => 'Manga scrape';

  @override
  String get taskKindMangaCache => 'Manga cache';

  @override
  String get mangaScrapeQueued => 'Manga scrape queued';

  @override
  String get mangaCacheQueued => 'Manga cache queued';

  @override
  String get taskKindMangaBuild => 'Build manga';

  @override
  String get taskKindUpload => 'Upload';

  @override
  String get taskKindMangaPack => 'Pack CBZ';

  @override
  String get mangaPackAction => 'Materialize as CBZ';

  @override
  String get mangaPackQueued => 'Pack queued';

  @override
  String get mangaPackHint =>
      'Pack a CBZ and upload it to the chosen account. Scrape only after the upload; the loose pages are deleted only after that scrape succeeds';

  @override
  String get mangaPackPickAccount => 'Choose an upload account';

  @override
  String get mangaPackNoUploadAccount => 'No account can upload';

  @override
  String get mangaBuildQueued => 'Build queued';

  @override
  String get mangaBuildPerDirTitle => 'One book per folder';

  @override
  String mangaBuildPerDirBody(int depth) {
    return 'Each image folder under this path becomes one book (up to $depth level(s)). You can keep using the app while it runs.';
  }

  @override
  String get mediaScanConfirmBodyFolder =>
      'Each selected location is listed in the background and its tracks are scraped. You can keep using the app while it runs.';

  @override
  String get mangaScrapeAction => 'Scrape metadata';

  @override
  String get mangaDirectRead => 'Read directly';

  @override
  String get mangaDownloadThenScrape => 'Download and scrape';

  @override
  String get mangaComicPreviewParsing => 'Parsing cover and info…';

  @override
  String mangaComicPreviewFailed(String e) {
    return 'Preview failed: $e';
  }

  @override
  String get mangaFieldVolume => 'Volume';

  @override
  String get mangaFieldNumber => 'Number';

  @override
  String mangaPreviewPageCount(int count) {
    return '$count pages';
  }

  @override
  String get folderMove => 'Move to…';

  @override
  String get folderCopy => 'Copy to…';

  @override
  String get folderMoveDone => 'Moved';

  @override
  String get folderCopyDone => 'Copied';

  @override
  String get folderCopySuffix => 'copy';

  @override
  String get folderAddManga => 'Manga / Books';

  @override
  String get folderAddMangaSeries => 'Manga / Series';

  @override
  String get folderTypeManga => 'Manga / Books';

  @override
  String get folderTypeMangaSeries => 'Manga / Series';

  @override
  String get mangaCacheSection => 'Manga cache';

  @override
  String get mangaCacheMaxMb => 'Manga cache limit (MB, 0=unlimited)';

  @override
  String get mangaCacheSizeLabel => 'Manga cache size';

  @override
  String get clearMangaCache => 'Clear manga cache';

  @override
  String get clearMangaCacheConfirm =>
      'Deletes archives and covers under manga_cache. Library metadata is kept.';

  @override
  String get musicViewMode => 'View';

  @override
  String get taskPartialFailed => 'Partially failed';

  @override
  String get taskAwaitingPlatform => 'Waiting for the system';

  @override
  String get progressReadingCloudMangaIndex => 'Reading the cloud manga index…';

  @override
  String progressAdoptingCloudMangas(Object count) {
    return 'Adopting $count cloud manga…';
  }

  @override
  String progressAppendingMangaSegments(Object count) {
    return 'Appending $count manga to a cloud delta shard…';
  }

  @override
  String get progressSyncingMangaProgress => 'Syncing reading progress…';

  @override
  String get progressUploadingFullMangaShards => 'Uploading full manga shards…';

  @override
  String stepMangaIncremental(
    Object adopted,
    Object progress,
    Object tombs,
    Object uploaded,
  ) {
    return 'Manga: uploaded $uploaded, adopted $adopted, deleted $tombs, progress changes $progress';
  }

  @override
  String stepSyncConflicts(Object count) {
    return 'Sync conflicts resolved: $count';
  }

  @override
  String stepMangaRebuildDone(Object count, Object shards) {
    return 'Manga rebuild done: $shards shards ($count local manga)';
  }

  @override
  String get progressSyncingFolders => 'Syncing folders…';

  @override
  String get stepFoldersUnchanged => 'Folders: no changes';

  @override
  String get stepFoldersPulled => 'Folders: cloud copy adopted';

  @override
  String get stepFoldersPushed => 'Folders: local copy uploaded';

  @override
  String get mangaSyncSection => 'Manga library';

  @override
  String mangaSyncSectionDesc(Object path) {
    return 'Manga library and reading progress live under $path; only changes upload, deletions land on rebuild.';
  }

  @override
  String get overwriteMangaTitle => 'Overwrite manga library from cloud';

  @override
  String get overwriteMangaBody =>
      'Downloads the cloud manga library and overwrites the local one.';

  @override
  String get overwriteMangaNote =>
      'Local manga index and unsynced changes are replaced; reading progress, cached manga and covers are kept.';

  @override
  String get destroyMangaTitle => 'Delete the manga library?';

  @override
  String get destroyMangaBody =>
      'Deletes the local manga library one by one: cache, cover and record of each, leaving a deletion record.';

  @override
  String get destroyMangaAction => 'Delete manga library';

  @override
  String destroyMangaDone(Object count) {
    return 'Deleted $count manga; deletion records upload on next sync, scheduled sync off';
  }

  @override
  String get rebuildCloudMangaTitle => 'Rebuild cloud manga library';

  @override
  String get mangasPerShard => 'Manga per shard';

  @override
  String get embedCoversInMangaShardsDesc =>
      'Each manga stores its own copy; off means the rebuilt cloud has no covers';

  @override
  String get tidyCloudMangaTitle => 'Tidy cloud manga library';

  @override
  String get foldersSyncSection => 'Folders';

  @override
  String foldersSyncSectionDesc(Object path) {
    return 'Folders are saved whole at $path; if both sides changed, the newer one wins as a whole.';
  }

  @override
  String get syncFoldersNow => 'Sync folders now';

  @override
  String get derivedPathManga => 'Manga library';

  @override
  String get derivedPathFolders => 'Folders';

  @override
  String get cacheRetentionSection => 'Expiry cleanup';

  @override
  String get cacheRetentionHint => 'Cleaned automatically by last access time';

  @override
  String get cacheSizeCapSection => 'Size limit';

  @override
  String get cacheSizeCapHint =>
      'Oldest-accessed files go first; 0 = unlimited';

  @override
  String get cacheClearAll => 'Clear all';

  @override
  String get cacheClearAllConfirm =>
      'Local cache only; library metadata and covers are kept';

  @override
  String cacheClearedFiles(Object count) {
    return 'Cleared $count cached file(s)';
  }

  @override
  String get folderSearchHint => 'Search folders';

  @override
  String get mangaDeleteTitle => 'Delete selected comics?';

  @override
  String mangaDeleteBody(Object count) {
    return 'Deletes $count comics with their cache and covers. This cannot be undone.';
  }

  @override
  String mangaBatchDeleteDone(Object count) {
    return 'Deleted $count manga';
  }

  @override
  String get mangaReadModeSection => 'Reading mode';

  @override
  String get mangaReadModeHint =>
      'Streaming fetches pages as you read; caching downloads the whole file first';

  @override
  String get mangaReadModeStream => 'Stream';

  @override
  String get mangaReadModeCache => 'Cache full file';

  @override
  String get mangaRangeUnsupportedRemember => 'Always cache from now on';

  @override
  String get imageViewerClose => 'Exit viewer';

  @override
  String get mangaRescanAction => 'Re-scan this book';

  @override
  String get mangaRescanHint =>
      'Pick the source folder; the page list is rebuilt and progress and metadata stay.';

  @override
  String get settingsAppSection => 'App and updates';

  @override
  String get settingsUpdate => 'Check for app updates';

  @override
  String get settingsUpdateSubtitle =>
      'Checks GitHub stable releases only when you tap it; never automatically';

  @override
  String get updateChecking => 'Checking for updates…';

  @override
  String updateUpToDate(Object version) {
    return 'You are up to date ($version)';
  }

  @override
  String updateAvailableTitle(Object version) {
    return 'Version $version is available';
  }

  @override
  String get updateAvailableBody =>
      'The matching APK will be downloaded, SHA-256 verified, then handed to the system installer.';

  @override
  String get updateDownloadInstall => 'Download and install';

  @override
  String updateDownloading(Object percent) {
    return 'Downloading update: $percent%';
  }

  @override
  String get updateInstallPermission =>
      'Allow this app to install unknown apps, then return and retry installation.';

  @override
  String get updateOpenPermission => 'Open install permission';

  @override
  String get updateInstallerStarted =>
      'The system installer is open. Confirm installation there.';

  @override
  String get updateNoCompatibleApk =>
      'This release has no APK for this device architecture.';

  @override
  String get updateUnsupported =>
      'In-app updates are available only in the production Android app.';

  @override
  String get updateCheckFailed =>
      'Update check failed: the update server could not be reached or its address did not resolve. Check your network and try again.';

  @override
  String get updateDownloadFailed =>
      'Update download failed: the download server could not be reached or its address did not resolve. Check your network and try again.';

  @override
  String updateFailed(Object error) {
    return 'Update failed: $error';
  }

  @override
  String get aboutUpdateChannelStable => 'Stable';

  @override
  String get aboutUpdateChannelPreview => 'Preview';

  @override
  String get aboutUpdateCheck => 'Check for updates';

  @override
  String get aboutUpdateChecking => 'Checking for updates';

  @override
  String get aboutUpdateCheckingBody => 'Reading the stable release.';

  @override
  String get aboutUpdateCheckingBodyPreview => 'Reading the preview release.';

  @override
  String get aboutUpdateFallbackTitle => 'Update service unavailable';

  @override
  String aboutUpdateFallbackBody(Object name) {
    return 'Showing the newest GitHub release ($name). This is not filtered by channel.';
  }

  @override
  String get aboutUpdateOpenReleases => 'Open releases';

  @override
  String get aboutUpdateChannelMismatch =>
      'The release does not match the selected channel, so it is not treated as up to date.';

  @override
  String get aboutUpdateDownloadedTitle => 'Update downloaded';

  @override
  String get aboutUpdateDownloadedBody =>
      'The APK was verified and is ready for the system installer.';

  @override
  String get aboutUpdateInstall => 'Install now';

  @override
  String get aboutUpdateErrorTitle => 'Update failed';

  @override
  String get aboutCopyError => 'Copy full error';

  @override
  String get aboutErrorCopied => 'Full error copied';

  @override
  String get aboutCreditsHarness =>
      'DeepSeek Harness: collaborative development and engineering assistance.';

  @override
  String get aboutCreditsOpenList =>
      'OpenList Teams: cloud-drive compatibility direction.';

  @override
  String get aboutCreditsRclone =>
      'rclone crypt: encrypted-file format and implementation direction.';

  @override
  String get aboutCreditsPackages =>
      'Other third-party packages and their licenses are listed below.';

  @override
  String get aboutAllLicenses => 'View all third-party packages and licenses';

  @override
  String get mangaLocalCbzBuild => 'Add from device';

  @override
  String get mangaLocalCbzPickAccount => 'Select upload account';

  @override
  String get mangaLocalCbzQueued =>
      'Building — check the task list for progress';

  @override
  String get mangaLocalCbzPickFolder => 'Select destination folder';

  @override
  String get mangaLocalCbzFolderHint => 'Choose the cloud folder to upload to:';

  @override
  String get mangaLocalCbzBrowse => 'Browse';

  @override
  String get mangaLocalCbzScanning => 'Scanning folder…';

  @override
  String get errNoWriteAccount => 'No writable account found';

  @override
  String get dlnaCast => 'Cast to TV';

  @override
  String get dlnaCastDesc => 'Stream to a DLNA/UPnP renderer on your network';

  @override
  String get dlnaDeviceSearch => 'Searching for devices…';

  @override
  String get dlnaNoDeviceFound => 'No devices found';

  @override
  String get dlnaRetrySearch => 'Search again';

  @override
  String get dlnaConnecting => 'Connecting…';

  @override
  String get dlnaDisconnect => 'Disconnect';

  @override
  String get dlnaCompatMode => 'Compat mode';

  @override
  String get dlnaRemuxContainer => 'Remux container';

  @override
  String get dlnaRemuxContainerDesc =>
      'Rewrap to MP4 without re-encoding (fast)';

  @override
  String get dlnaTranscodeVideo => 'Transcode video';

  @override
  String get dlnaTranscodeVideoDesc => 'Convert video to H.264 (high CPU)';

  @override
  String get dlnaTranscodeAudio => 'Transcode audio';

  @override
  String get dlnaTranscodeAudioDesc => 'Convert audio to AAC';

  @override
  String get dlnaCastQueue => 'Cast queue';

  @override
  String get dlnaRenderer => 'Renderer';

  @override
  String get customDownloadDir => 'Custom Download Directory';

  @override
  String get customDownloadDirSubtitle =>
      'Save downloaded files to your chosen folder';

  @override
  String customDownloadDirCurrent(String name) {
    return 'Current directory: $name';
  }

  @override
  String get customDownloadDirDefault => 'System Downloads';

  @override
  String get customDownloadDirRepick => 'Choose Different Folder';

  @override
  String get customDownloadDirAndroid11Note =>
      'Android 11+ cannot select the Download root directly. Please select or create a subfolder within it.';

  @override
  String get customDownloadDirSafNote =>
      'Custom folders use Storage Access Framework (SAF) write access, which can bypass some OEM limits on the system Downloads folder.';

  @override
  String get customDownloadDirPickCancelled =>
      'No folder selected, still using system Downloads';

  @override
  String get customDownloadDirFallback =>
      'Custom download directory is no longer accessible, switched back to system Downloads';

  @override
  String get errCustomDirInvalid =>
      'Custom download directory is no longer accessible, switched back to system Downloads. You can retry this task.';

  @override
  String locationCustomDownloadDir(String name) {
    return '$name';
  }

  @override
  String get exportErrStoragePermissionDenied =>
      'No storage permission, cannot write to public directory';

  @override
  String get exportFellBackNotice =>
      'Custom download directory is no longer accessible, saved to system Downloads instead';

  @override
  String get dupTaskTitle => 'Duplicate Task Exists';

  @override
  String get dupTaskBody => 'A duplicate task already exists. Restart it?';

  @override
  String dupTaskBatchBody(int count) {
    return '$count duplicate tasks found. Restart all?';
  }

  @override
  String get dupTaskRestart => 'Restart';

  @override
  String get dupTaskRestartAll => 'Restart All';

  @override
  String get dupTaskSkip => 'Skip';

  @override
  String get dlSavedGeneric => 'Downloaded';

  @override
  String get driverNameCtFile => 'CtFile';

  @override
  String get formHintCtFileSession =>
      'Required; generate from CtFile backend admin panel 开放接口登录密钥管理. See OpenList docs (ctfile driver page)';

  @override
  String get formLabelCloudType => 'Cloud Type';

  @override
  String get tagVip => 'Member';

  @override
  String get tagSuperVip => 'Super VIP';

  @override
  String tagBwRemaining(String amount) {
    return '$amount left';
  }

  @override
  String get formOptionCtFilePublic => 'Public cloud';

  @override
  String get formOptionCtFilePrivate => 'Private cloud';

  @override
  String get formLabelCtFileListCacheSec => 'List cache (seconds)';

  @override
  String get formHintCtFileListCacheSec =>
      'How long to cache folder listings; default 60, 0 disables';

  @override
  String get formLabelCtFileRequestIntervalMs => 'Request interval (ms)';

  @override
  String get formHintCtFileRequestIntervalMs =>
      'Minimum gap between API calls; default 400, 0 disables';

  @override
  String get fileQueuedOrSaved =>
      'This file is already in the task queue or downloaded';

  @override
  String get fileQueuedOrSavedShort => 'This file is already queued or saved';

  @override
  String get dlnaHitCopy => 'Copy';

  @override
  String get dlnaHitHw => 'HW';

  @override
  String get dlnaHitSw => 'SW';

  @override
  String get dlnaHitVideo => 'Video';

  @override
  String get dlnaHitAudio => 'Audio';

  @override
  String get settingsDlnaSection => 'DLNA casting';

  @override
  String get settingsTranscodePreset => 'Transcode preset';

  @override
  String get settingsManagePresets => 'Manage presets';

  @override
  String get settingsDefaultDirect => 'Default passthrough';

  @override
  String get settingsDefaultDirectSubtitle =>
      'Cast without transcoding by default';

  @override
  String get settingsMkvPassthrough => 'MKV passthrough (no transcode)';

  @override
  String get settingsTranscodeCache => 'Transcode cache';

  @override
  String get settingsCacheBudget => 'Cache budget';

  @override
  String get settingsCacheBudgetTitle => 'Transcode cache budget';

  @override
  String get settingsClearTranscodeCache => 'Clear cache';

  @override
  String get cacheBudgetMustBePositive =>
      'The budget must be greater than 0 MB';

  @override
  String get openApiSettingsTitle => 'OpenAPI settings';

  @override
  String get openApiSettingsSubtitle =>
      'Configure external API access and auth';

  @override
  String get codecCapsSectionTitle => 'Device encoder capabilities';

  @override
  String get codecCapsLoading => 'Querying device encoders…';

  @override
  String get codecCapsUnavailable =>
      'Could not query device encoders (casting and transcoding are unaffected)';

  @override
  String get codecCapsEmpty => 'No hardware encoders reported';

  @override
  String get codecCapsRetry => 'Probe again';

  @override
  String get codecCapsHardware => 'Hardware encoder';

  @override
  String get codecCapsSoftware => 'Software encoder';

  @override
  String get codecCapsRateControl => 'Rate control';

  @override
  String get codecCapsBitrateRange => 'Bitrate range';

  @override
  String get codecCapsResolutionRange => 'Resolution range';

  @override
  String get codecCapsAlignment => 'Alignment';

  @override
  String get codecCapsFpsRange => 'Frame rate range';

  @override
  String get codecCapsProfileLevels => 'Profile / Level';

  @override
  String get codecCapsNotReported => 'Not reported';

  @override
  String get codecCapsCodecH264 => 'H.264';

  @override
  String get codecCapsCodecHevc => 'H.265 (HEVC)';

  @override
  String get codecCapsCodecMpeg4 => 'MPEG-4';

  @override
  String cacheBudgetUpdated(Object mb) {
    return 'Budget set to $mb MB; applies to new casts';
  }

  @override
  String get restoreCovers => 'Restore covers';

  @override
  String get sourceEntriesMigrate => 'Migrate related music & manga entries';

  @override
  String get sourceEntriesDelete => 'Delete related entries';

  @override
  String get sourceEntriesKeep => 'Delete the source only, keep entries';

  @override
  String get sourceEntriesPickTarget => 'Move entries to which source';

  @override
  String sourceEntriesMigrated(int count) {
    return 'Moved $count entries';
  }

  @override
  String sourceEntriesDeleted(int count) {
    return 'Deleted $count entries';
  }

  @override
  String sourceEntriesFailed(String error) {
    return 'Failed to update related entries: $error';
  }
}
