import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/account_capabilities.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/manga.dart';
import '../models/manga_read_mode.dart';
import '../models/manga_build.dart';
import '../models/file_actions.dart';
import '../models/play_open_mode.dart';
import '../models/playback_queue_source.dart';
import '../models/file_type_config.dart';
import '../models/webdav_account.dart';
import '../models/webdav_item.dart';
import '../providers/app_state.dart';
import '../services/accounts_service.dart';
import '../services/audio_player_service.dart';
import '../services/webdav_service.dart';
import '../services/cache_service.dart';
import '../models/queue_models.dart';
import '../services/queue_service.dart';
import '../services/library_actions.dart';
import '../services/settings_service.dart';
import '../services/manga_library_service.dart';
import '../services/manga_cover_writer.dart';
import '../services/platform_export_service.dart';
import '../services/dlna_cast_service.dart';
import '../utils/app_snack.dart';
import '../utils/remote_path.dart';
import '../utils/manga_file_types.dart';
import '../widgets/dlna_device_sheet.dart';
import '../utils/manga_scan_walk.dart';
import '../utils/manga_identity.dart';
import '../utils/track_identity.dart';
import '../utils/audio_extensions.dart';
import '../utils/back_handler_registry.dart';
import '../utils/selection_controller.dart';
import '../utils/cbz_range_zip.dart';
import '../utils/cue_sheet.dart';
import '../widgets/app_bottom_sheet.dart';
import '../widgets/manga_comic_preview_sheet.dart';
import '../widgets/manga_ingest_confirm_sheet.dart';
import '../widgets/marquee_text.dart';
import '../widgets/selection_toolbar.dart';
import '../widgets/track_status_chip.dart';
import '../utils/webdav_errors.dart';
import '../widgets/webdav_error_dialog.dart';
import 'accounts_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/meta_text.dart';
import 'home_shell.dart';
import 'image_viewer_screen.dart';
import 'manga_library_screen.dart' show openMangaReader;
import 'video_player_screen.dart';
import 'webdav_folder_picker_screen.dart';

/// 第一次选中网络库标签时才允许列目录。
///
/// [shellTab] 为 null（不在壳里）或还停在别的标签时不列；已经列过
/// （[alreadyOpened]）再切回也不列。IndexedStack 会在启动时挂上本页。
bool shouldOpenNetworkLibrary({
  required int? shellTab,
  required bool alreadyOpened,
}) {
  return !alreadyOpened && shellTab == kNetworkLibraryTabIndex;
}

/// 网络库：multi-WebDAV browse. Shows entry names only (no full remote paths).
class NetworkLibraryScreen extends StatefulWidget {
  const NetworkLibraryScreen({super.key});

  @override
  State<NetworkLibraryScreen> createState() => _NetworkLibraryScreenState();
}

class _NetworkLibraryScreenState extends State<NetworkLibraryScreen> {
  final List<String> _stack = ['/'];
  List<WebDavItem> _items = [];
  bool _loading = false;
  String? _error;

  /// 列表请求序号：每次 [_load] 递增。响应回来若序号已过期（期间用户又点了
  /// 其他目录或返回），直接丢弃结果——「动画先行」后页面已显示新路径的加载
  /// 动画，旧路径的迟到响应绝不能再写回来（真机反馈的返回后打开错误目录）。
  int _loadSeq = 0;

  /// [_ensureAndLoad] 防重入：它 await 期间 build 守卫可能每帧又满足一次
  /// （crypt 源被删时 registerAccounts 抛错被跳过、notifyListeners 连环触发），
  /// 不加标志会每帧并发一份全量重建——真机表现为「无限重试拖慢运行」。
  bool _ensureInFlight = false;

  /// 连续加载失败次数。自动重试（账号切换守卫 / 网络恢复）超过 [_kMaxLoadFailures]
  /// 次后停手，停在错误界面等用户手动点「重试」。
  /// 手动重试、成功加载都会清零。
  int _loadFailures = 0;

  static const int _kMaxLoadFailures = 3;

  /// 网络恢复事件：失败停在错误界面时自动重试一次（复用下载队列的
  /// connectivity_plus 模式；仅在线时唤醒，离线事件忽略）。
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  /// 用户是否已经选中过网络库标签。IndexedStack 会在启动时就把本页
  /// 挂上，initState 里列目录会在用户打开标签前打到 WebDAV / 云盘
  /// （401/403）。只在第一次真正选中时置位；之后切走再切回不重新列。
  bool _openedNetworkTab = false;

  /// 多选状态。选中数由 [SelectionController] 统一判定「是不是全选」，
  /// 全选按钮因此会在计数打满时变成叉号，而不必记住用户按过它。
  SelectionController _selection = const SelectionController();

  String get _path => _stack.last;

  String _itemKey(WebDavItem item) =>
      '${item.isDirectory ? 'd' : 'f'}\u0000${item.path}';

  List<WebDavItem> get _selectedItems =>
      _items.where((e) => _selection.contains(_itemKey(e))).toList();

  bool get _selecting => _selection.active;

  void _exitSelect() => setState(() => _selection = _selection.exit());

  /// 列表内容换了（进入目录 / 刷新）之后重新数一遍可选条目。
  void _syncSelectionTotal() {
    _selection = _selection.sync(
      total: _items.length,
      validKeys: _items.map(_itemKey),
    );
  }

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsService>();
    if (settings.networkRememberLastPath &&
        settings.networkLastPath != '/' &&
        settings.networkLastPath.isNotEmpty) {
      _stack.add(settings.networkLastPath);
    }
    // Take the system back key for directory navigation / multi-select.
    BackHandlerRegistry.register(
      _handleSystemBack,
      tab: kNetworkLibraryTabIndex,
    );
    // 网络恢复时若停在错误界面（自动重试已耗尽），补一次自动重试。
    _connectivitySub ??= Connectivity().onConnectivityChanged.listen((results) {
      final online = results.any((r) => r != ConnectivityResult.none);
      if (!online || !mounted) return;
      if (_error != null && _loadFailures >= _kMaxLoadFailures) {
        _loadFailures = 0; // 网络变化 = 新的一轮（用户要求网络检测可用于此）。
        _ensureAndLoad();
      }
    });
  }

  @override
  void dispose() {
    BackHandlerRegistry.unregister(_handleSystemBack);
    _connectivitySub?.cancel();
    _connectivitySub = null;
    super.dispose();
  }

  Future<void> _ensureAndLoad() async {
    // 防重入：await 期间 build 守卫可能再次调度本函数（每帧一次），
    // 并发多份 registerAllAccounts 会拖慢整个应用（真机反馈）。
    if (_ensureInFlight) return;
    _ensureInFlight = true;
    try {
      await _ensureAndLoadInner();
    } finally {
      _ensureInFlight = false;
    }
  }

  Future<void> _ensureAndLoadInner() async {
    final l10n = AppLocalizations.of(context)!;
    final app = context.read<AppState>();
    final accounts = context.read<AccountsService>();
    if (!accounts.hasAccounts) {
      setState(() {
        _error = l10n.accountRequired;
        _items = [];
      });
      return;
    }
    // Make sure every account has a client before the first request. Without
    // this the very first listing could go out with no credentials and fail as
    // 401/403 for every configured account — which popped one permission dialog
    // per account the first time the library was listed.
    await app.registerAllAccounts();
    // Bring the browsing pointer in line with the selected account. Previously
    // this was only done when the ids differed, and the reload loop below could
    // fire again before the first load finished — producing duplicate dialogs.
    _browsedAccountId = accounts.activeAccountId;
    await _load();
  }

  /// 拉取当前 [_path] 的列表。「动画先行」：调用方先改路径并 setState 出加载
  /// 动画，这里只负责发请求。响应带请求序号，过期（期间又导航过）即丢弃，
  /// 避免旧目录内容写进新路径的页面。
  Future<void> _load() async {
    final l10n = AppLocalizations.of(context)!;
    final seq = ++_loadSeq;
    final webDav = context.read<WebDavService>();
    final accounts = context.read<AccountsService>();
    if (!accounts.hasAccounts) {
      if (seq != _loadSeq) return;
      setState(() {
        _error = l10n.accountRequired;
        _items = [];
        _loading = false;
      });
      return;
    }
    if (!webDav.hasAccount(accounts.activeAccountId ?? '')) {
      await context.read<AppState>().registerAllAccounts();
    }
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final fileTypes = context.read<SettingsService>().fileTypes;
      // Resolve the account once for both the request and the bookkeeping, so the
      // listing and [_browsedAccountId] can never disagree.
      final accountId = _accountId;
      if (accountId == null) {
        if (seq != _loadSeq) return;
        setState(() => _loading = false);
        return;
      }
      final items = await webDav.listDirectory(
        accountId,
        _path,
        fileTypes: fileTypes,
      );
      if (!mounted || seq != _loadSeq) return; // 过期响应：丢弃。
      setState(() {
        _items = items;
        _browsedAccountId = accountId;
        _loading = false;
        _loadFailures = 0; // 成功即清零。
        _syncSelectionTotal();
      });
    } catch (e) {
      if (!mounted || seq != _loadSeq) return; // 过期响应：丢弃错误。
      _loadFailures++;
      final giveUp = _loadFailures >= _kMaxLoadFailures;
      setState(() {
        _error = giveUp
            ? AppLocalizations.of(context)!
                  .netLoadGiveUpFailed(e.toString(), _loadFailures)
            : e.toString();
        _loading = false;
        _items = [];
      });
      // Show the permission dialog at most once per account per session: it used
      // to reappear on every reload (the reload guard could fire repeatedly
      // before the first listing finished), which on startup looked like "a
      // permission error every time, one per configured account".
      final accountId = _accountId;
      if (isWebDavPermissionError(e) &&
          accountId != null &&
          _permissionWarned.add(accountId)) {
        await showWebDavErrorDialog(context, e);
      }
    }
  }

  Future<void> _onAccountChanged(String? id) async {
    if (id == null) return;
    await context.read<AppState>().switchAccount(id);
    _stack
      ..clear()
      ..add('/');
    _persistPath();
    await _load();
  }

  /// 进入子目录。「动画先行」（真机反馈）：**先**更新路径并立即显示加载动画，
  /// 再发请求——用户点下去马上看到切页反馈，快速连点也只是换目标重新加载；
  /// 旧目录的迟到响应由 [_loadSeq] 作废，不会再写回页面。
  void _enterDir(WebDavItem item) {
    setState(() {
      _stack.add(item.path);
      _items = [];
      _error = null;
      _loading = true;
    });
    _persistPath();
    _load();
  }

  /// 返回上一级。同样动画先行：立即显示上级路径的加载动画。
  void _goUp() {
    if (_stack.length <= 1) return;
    setState(() {
      _stack.removeLast();
      _items = [];
      _error = null;
      _loading = true;
    });
    _persistPath();
    _load();
  }

  /// Handles the system back key for this tab.
  ///
  /// Returns true when the gesture was consumed here: leave multi-select, or walk
  /// up one directory. Returns false at the root so the shell keeps its usual
  /// root-back behaviour (return to the home tab / send the task to the
  /// background).
  bool _handleSystemBack() {
    if (!mounted) return false;
    if (_selection.active) {
      _exitSelect();
      return true;
    }
    if (_stack.length > 1) {
      _goUp();
      return true;
    }
    return false;
  }

  void _persistPath() {
    final settings = context.read<SettingsService>();
    if (settings.networkRememberLastPath) {
      settings.setNetworkLastPath(_path);
    }
  }

  /// Account the network library is browsing — always the *current* active
  /// account, never a cached one.
  ///
  /// This used to be `_boundAccountId ?? active`, and `_boundAccountId` was only
  /// updated *after* a load finished. Switching accounts therefore listed the
  /// previous account's directory ("落后一次") because the directory request still
  /// used the stale cached id.
  String? get _accountId => context.read<AccountsService>().activeAccountId;

  /// 当前浏览账号是否具备「创建文件夹」能力（按钮遮罩，99 §7.2.6）。
  bool get _canCreateFolder {
    final id = _accountId;
    if (id == null) return false;
    return context.read<WebDavService>().can(id, AccountCaps.mkdir);
  }

  /// 当前浏览账号是否具备「上传」能力（按钮遮罩，查 AccountCaps.write）。
  bool get _canUpload {
    final id = _accountId;
    if (id == null) return false;
    return context.read<WebDavService>().can(id, AccountCaps.write);
  }

  /// Library binding name for a local WebDAV account id.
  String _nameFor(String accountId) =>
      context.read<AccountsService>().nameForAccount(accountId) ?? '';

  /// The account whose directory the current [_items] belong to. Only used to
  /// detect an external account switch for reloading.
  String? _browsedAccountId;

  /// Accounts already warned about a permission failure this session, so a
  /// retry loop cannot stack dialogs.
  final Set<String> _permissionWarned = {};

  /// 点按条目的统一入口：文件夹进目录，文件走**文件动作模型**。
  Future<void> _activateItem(WebDavItem item) async {
    if (item.isDirectory) {
      _enterDir(item);
      return;
    }
    await _runDefaultAction(item);
  }

  /// 这个条目在这份设置下的默认动作。
  FileAction _defaultActionFor(WebDavItem item) {
    final settings = context.read<SettingsService>();
    if (item.category == FileCategory.music) {
      return settings.musicDefaultOpenAction;
    }
    return settings.fileActions.forCategory(item.category);
  }

  /// 按设置的动作处理一个文件。
  ///
  /// 音乐默认打开走 [PlayOpenMode]（缓存播放 / 串流播放），会真正起播；
  /// 菜单里的「缓存」仍只入队。其它类别仍走 [FileAction]。
  Future<void> _runDefaultAction(WebDavItem item) async {
    if (!item.isDirectory && item.category == FileCategory.music) {
      final mode = context.read<SettingsService>().musicDefaultStream
          ? PlayOpenMode.stream
          : PlayOpenMode.cache;
      await _playMusic(item, mode: mode);
      return;
    }
    final decision = judgeAction(
      action: _defaultActionFor(item),
      category: item.category,
      isDirectory: item.isDirectory,
    );
    if (!decision.allowed) {
      AppSnack.error(
        context,
        decision.reason?.label(AppLocalizations.of(context)!) ??
            AppLocalizations.of(context)!.fileActionNotApplicableGeneric,
      );
      return;
    }
    await _runAction(item, decision.action);
  }

  /// 在条目上执行一个**已判定合法**的动作。
  Future<void> _runAction(WebDavItem item, FileAction action) async {
    switch (action) {
      case FileAction.cacheMusic:
        await _cacheMusic(item);
      case FileAction.download:
        await _downloadItem(item);
      case FileAction.stream:
        await _openVideo(item);
      case FileAction.readCue:
        await _openCue(item);
      case FileAction.scrapeCue:
        // 与「扫描音乐」同一个入口：远端列出该 .cue 的曲目后逐条入库。
        await _scanSelection(const [], [item]);
      case FileAction.streamMusic:
        await _streamMusic(item);
      case FileAction.viewImage:
        await _openImage(item);
      case FileAction.downloadToGallery:
        await _downloadToGallery(item);
      case FileAction.addToMangaLibrary:
        await _ingestComicFile(item);
    }
  }

  /// 图片 → 临时文件查看。不进下载队列，也不走视频手势。
  Future<void> _openImage(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final siblings = _items.where((e) => e.isImage).toList();
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => ImageViewerScreen(
          accountId: accountId,
          folderPath: _path,
          initial: item,
          siblings: siblings,
        ),
      ),
    );
  }

  /// 视频 → 远端流式播放（复用视频播放页与它的后台/通知栈）。
  Future<void> _openVideo(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    // Build a play queue from this folder: the already-listed videos seed it so
    // playback starts immediately, and the player keeps scanning in the
    // background to extend 上一个 / 下一个.
    final seed = VideoQueueSeed(
      accountId: accountId,
      folderPath: _path,
      current: item,
      siblings: _items.where((e) => e.isVideo).toList(),
      folderListing: _items,
    );
    // 界面先落地：源解析交给页内 loader（云盘要三跳网络，原来会卡住整条
    // 跳转链）；「伪装成视频的音频」由视频页解析后走统一 AudioPlayerService。
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(
          sourceLoader: () => context.read<WebDavService>().resolveStreamSource(
            remotePath: item.path,
            name: item.name,
            accountId: accountId,
          ),
          seed: seed,
        ),
      ),
    );
  }

  /// 音乐 → 应用音频缓存，完成后 ingest 进音乐库。
  ///
  /// 成功时**刻意不出提示**：`enqueue` 对未缓存的文件要等整段下载结束才
  /// 返回，这时弹「已加入同步」会出现在下载完成的那一刻。行上的状态标签
  /// 与下载队列已经在显示进度，只有失败才说话。
  Future<void> _cacheMusic(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final sourceName = _nameFor(accountId);
    final queue = context.read<QueueService>();
    try {
      await queue.ensureQueued(sourceName, item.path, fileName: item.name);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      AppSnack.error(
        context,
        l10n.netEnqueueFailed(QueueService.describeError(e.toString(), l10n)),
      );
    }
  }

  /// Public tasks that block a fresh enqueue: pending/active/completed rows for
  /// the same account+remote. Failed/partial/cancelled do not block.
  QueueTask? _blockingPublic(String sourceName, String remotePath) {
    for (final task in context.read<QueueService>().tasks) {
      if (task.target != QueueTarget.public) continue;
      if (task.sourceName != sourceName || task.remotePath != remotePath) {
        continue;
      }
      if (task.status == QueueTaskStatus.pending ||
          task.status == QueueTaskStatus.active ||
          task.status == QueueTaskStatus.completed) {
        return task;
      }
    }
    return null;
  }

  /// 任何文件 → 系统下载目录（不缓存、不进音乐库）。
  Future<void> _downloadItem(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final sourceName = _nameFor(accountId);
    final queue = context.read<QueueService>();

    // 检查是否有重复任务
    final blocking = _blockingPublic(sourceName, item.path);

    if (blocking != null) {
      // 有重复任务，弹窗询问
      final l10n = AppLocalizations.of(context)!;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.dupTaskTitle),
          content: Text(l10n.dupTaskBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.dupTaskSkip),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.dupTaskRestart),
            ),
          ],
        ),
      );

      if (confirmed != true || !mounted) return;

      // 确认：重新入队
      try {
        await queue.replacePublic(
          sourceName,
          item.path,
          fileName: item.name,
        );
      } catch (e) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        AppSnack.error(
          context,
          l10n.netEnqueueFailed(QueueService.describeError(e.toString(), l10n)),
        );
      }
      return;
    }

    // 无重复：正常入队
    try {
      await queue.enqueuePublic(sourceName, item.path, fileName: item.name);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      AppSnack.error(
        context,
        l10n.netEnqueueFailed(QueueService.describeError(e.toString(), l10n)),
      );
    }
  }

  /// 菜单「串流」：仅本次串流播放。
  Future<void> _streamMusic(WebDavItem item) async {
    await _playMusic(item, mode: PlayOpenMode.stream);
  }

  /// 网络库音乐：按当前路径生成队列，按 [mode] 起播。
  Future<void> _playMusic(WebDavItem item, {required PlayOpenMode mode}) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name ?? '';
    if (sourceName.isEmpty) return;
    final siblings = _items
        .where((e) => e.category == FileCategory.music)
        .toList();
    if (siblings.isEmpty) siblings.add(item);
    final playlist = [
      for (final e in siblings)
        TrackInfo(
          sourceName: sourceName,
          accountId: accountId,
          remotePath: e.path,
          fileName: e.name,
        ),
    ];
    final track = TrackInfo(
      sourceName: sourceName,
      accountId: accountId,
      remotePath: item.path,
      fileName: item.name,
    );
    final settings = context.read<SettingsService>();
    final player = context.read<AudioPlayerService>();
    final source = PlaybackQueueSource.networkFolder(
      accountId: accountId,
      folderPath: _path,
      includeSubdirs: settings.audioScanSubdirs,
      maxDepth: settings.audioPlaylistMaxDepth,
    );
    final hadQueue = player.queue.isNotEmpty;
    await player.playTrack(
      track,
      playlist: playlist,
      mode: mode,
      source: source,
    );
    // Only the queue-building play loads the folder context; later taps while a
    // queue exists are prepended as a single song (user rule), so no walk.
    if (hadQueue) return;
    // Playback already started from the current directory listing; extend into
    // the configured subdirectory window in the background (never awaited).
    unawaited(
      player.extendNetworkFolderQueue(
        accountId: accountId,
        sourceName: sourceName,
        rootPath: _path,
        includeSubdirs: settings.audioScanSubdirs,
        maxDepth: settings.audioPlaylistMaxDepth,
      ),
    );
  }

  /// 多选「下载」：**逐项按类型分发**，而不是把所有东西都当成音频。
  ///

  /// 行菜单与工具栏共用同一套入口。
  Future<void> _enqueueFolder(WebDavItem folder) =>
      _cacheMusicSelection([folder], const []);

  Future<void> _openCue(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    // Show loading while fetching/parsing — do NOT enqueue downloads yet.
    final loadingDialog = showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 20),
            Expanded(child: Text(AppLocalizations.of(ctx)!.netParsingCue)),
          ],
        ),
      ),
    );
    try {
      final webDav = context.read<WebDavService>();
      final bytes = await webDav.readAsBytes(_accountId!, item.path);
      final sheet = CueSheet.parseOrNull(decodeCueText(bytes));
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop(); // close loading
      // Do not stack the preview sheet on a dialog still in its pop animation.
      await loadingDialog;
      if (!mounted) return;
      if (sheet == null) {
        AppSnack.show(context, AppLocalizations.of(context)!.dlErrCueMalformed);
        return;
      }
      await _showCuePreview(item, sheet);
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      await loadingDialog;
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      AppSnack.show(
        context,
        l10n.netCueReadFailed(
          QueueService.describeError(e.toString(), l10n),
        ),
      );
    }
  }

  Future<void> _showCuePreview(WebDavItem item, CueSheet sheet) async {
    final accountId = _accountId;
    if (accountId == null) return;
    // Group tracks by referenced audio FILE when multiple FILEs exist.
    final byFile = <String, List<CueTrack>>{};
    for (final t in sheet.tracks) {
      byFile.putIfAbsent(t.fileName, () => []).add(t);
    }
    final multiFile = byFile.length > 1;

    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        final height = MediaQuery.of(ctx).size.height * 0.75;
        return SafeArea(
          child: SizedBox(
            height: height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text(
                    (sheet.title != null && sheet.title!.isNotEmpty)
                        ? sheet.title!
                        : item.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
                if (sheet.performer != null && sheet.performer!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      sheet.performer!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: MetaText(
                    multiFile
                        ? AppLocalizations.of(ctx)!.netCueGroupTitleMulti(
                            byFile.length,
                            sheet.tracks.length,
                          )
                        : AppLocalizations.of(ctx)!
                              .netCueGroupTitle(sheet.tracks.length),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: MetaText(
                    AppLocalizations.of(ctx)!.netCueGroupSubtitle,
                    maxLines: 2,
                  ),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Expanded(
                  child: ListView(
                    children: [
                      for (final entry in byFile.entries) ...[
                        if (multiFile)
                          ListTile(
                            dense: true,
                            leading: const Icon(
                              Icons.audio_file_outlined,
                              size: 20,
                            ),
                            title: Text(
                              entry.key,
                              style: const TextStyle(
                                color: AppColors.accent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        for (final t in entry.value)
                          ListTile(
                            dense: true,
                            title: Text(
                              '${t.number.toString().padLeft(2, '0')}-${t.title?.isNotEmpty == true ? t.title! : 'Track ${t.number}'}',
                            ),
                            subtitle:
                                (t.performer != null && t.performer!.isNotEmpty)
                                ? Text(t.performer!)
                                : null,
                          ),
                      ],
                    ],
                  ),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  // 关闭不占按钮位：下滑 / 返回键 / 点遮罩都能关。
                  // 第一行播放 + 下载，第二行整行刮削。
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => Navigator.pop(ctx, 'play'),
                              icon: const Icon(Icons.play_arrow),
                              label: Text(AppLocalizations.of(ctx)!.play),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: () => Navigator.pop(ctx, 'download'),
                              icon: const Icon(Icons.download),
                              label: Text(AppLocalizations.of(ctx)!.download),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.pop(ctx, 'scrape'),
                        icon: const Icon(Icons.travel_explore_outlined),
                        label: Text(AppLocalizations.of(ctx)!.taskKindScan),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (action == 'scrape' && mounted) {
      await _scanSelection(const [], [item]);
      return;
    }
    if (action == 'play' && mounted) {
      await _playCueGroup(item, sheet);
      return;
    }
    if (action != 'download' || !mounted) return;
    await _downloadCueGroup(item, sheet);
  }

  /// Stream a CUE album straight from the network library: one queue of virtual
  /// slices sharing the backing audio URL. Missing rows are ingested by the
  /// queue enrichment pump, then the queue metadata refreshes in place.
  Future<void> _playCueGroup(WebDavItem item, CueSheet sheet) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final sourceName = _nameFor(accountId);
    if (sourceName.isEmpty) return;
    final audioRemotes = sheet.audioRemotePaths(item.path);
    final ranges = cueClipRanges(sheet.tracks);
    final entries = <TrackInfo>[];
    for (var i = 0; i < sheet.tracks.length; i++) {
      final ct = sheet.tracks[i];
      final range = ranges[i];
      final base = ct.fileName.replaceAll('\\', '/').split('/').last;
      final resolved = audioRemotes.firstWhere(
        (r) => r.split('/').last == base,
        orElse: () =>
            audioRemotes.isNotEmpty ? audioRemotes.first : ct.fileName,
      );
      final merged = mergeCueOverFileTags(sheet: sheet, cueTrack: ct);
      final title = merged.title ?? 'Track ${ct.number}';
      entries.add(
        TrackInfo(
          sourceName: sourceName,
          accountId: accountId,
          remotePath: cueVirtualRemotePath(resolved, ct.number),
          fileName: title,
          title: title,
          artist: merged.artist,
          albumArtist: merged.albumArtist,
          album: merged.album,
          duration: range.end == null ? null : range.end! - range.start,
          trackNumber: merged.trackNumber,
          trackTotal: sheet.tracks.length,
          year: merged.year,
          genre: merged.genre,
          cueRemotePath: item.path,
          cueTrackIndex: ct.number,
          audioRemotePath: resolved,
          clipStart: range.start,
          clipEnd: range.end,
        ),
      );
    }
    if (entries.isEmpty) return;
    final settings = context.read<SettingsService>();
    final mode = settings.musicDefaultStream
        ? PlayOpenMode.stream
        : PlayOpenMode.cache;
    await context.read<AudioPlayerService>().playTrack(
      entries.first,
      playlist: entries,
      mode: mode,
      source: PlaybackQueueSource.cueAlbum(
        accountId: accountId,
        folderPath: remoteParent(item.path) ?? '/',
        cueRemotePath: item.path,
      ),
    );
  }

  Future<void> _downloadCueGroup(WebDavItem item, CueSheet sheet) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final sourceName = _nameFor(accountId);
    try {
      await enqueueCueGroup(
        context,
        sourceName: sourceName,
        cueRemotePath: item.path,
        preParsed: sheet,
      );
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      AppSnack.error(
        context,
        l10n.netCueDownloadFailed(
          QueueService.describeError(e.toString(), l10n),
        ),
      );
    }
  }

  /// 单文件右侧「更多」菜单。
  ///
  /// 与 T1 的动作模型对齐：主行动那一条**就是**设置里选的默认动作（文案随之
  /// 变化），其余是该类别允许的其它动作，最后才是重命名 / 复制 / 移动 /
  /// 删除这些与类型无关的条目。上一版三处各写一套判定（音乐写「播放（仅
  /// 本地缓存）」、视频只有播放、普通文件只有下载），已经开始互相打架。
  Future<void> _showItemMenu(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final settings = context.read<SettingsService>();
    final l10n = AppLocalizations.of(context)!;
    final defaultAction = settings.fileActions.forCategory(item.category);
    final otherActions = FileActionCatalog.forCategory(item.category)
        .where((a) => a != defaultAction)
        .toList();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      isScrollControlled: true,
      shape: AppBottomSheet.shape,
      builder: (ctx) {
        return AppBottomSheet(
          padding: const EdgeInsets.only(bottom: 8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    item.isDirectory
                        ? l10n.netFolder
                        : item.category.label(l10n),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                // 文件夹也是两条独立的线：缓存里面的音频，或整棵目录树下载。
                if (item.isDirectory) ...[
                  ListTile(
                    leading: const Icon(Icons.library_music_outlined),
                    title: Text(l10n.netCacheFolderAudio),
                    subtitle: Text(l10n.netCacheFolderAudioDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      _enqueueFolder(item);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.travel_explore_outlined),
                    title: Text(l10n.netScanMusic),
                    subtitle: Text(l10n.netScanMusicDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      unawaited(_scanSelection([item], const []));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.menu_book_outlined),
                    title: Text(l10n.mangaScanComics),
                    subtitle: Text(l10n.mangaScanComicsDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      unawaited(_scanComicContainers(item));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.create_new_folder_outlined),
                    title: Text(l10n.mangaCreateMerged),
                    subtitle: Text(l10n.mangaCreateMergedDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      unawaited(_createMangaMerged(item));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.folder_copy_outlined),
                    title: Text(l10n.mangaCreatePerDir),
                    subtitle: Text(l10n.mangaCreatePerDirDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      unawaited(_createMangaPerDir(item));
                    },
                  ),
                  ListTile(
                    // 下载就是下载：图标跟工具栏、跟文件行一致，不因对象是
                    // 文件夹就换一个（用户明确要求）。
                    leading: const Icon(Icons.download),
                    title: Text(l10n.netDownloadWholeFolder),
                    subtitle: Text(l10n.netDownloadWholeFolderDesc),
                    onTap: () {
                      Navigator.pop(ctx);
                      _downloadSelection([item], const []);
                    },
                  ),
                ] else ...[
                  ListTile(
                    leading: Icon(_actionIcon(defaultAction)),
                    title: Text(defaultAction.label(l10n)),
                    onTap: () {
                      Navigator.pop(ctx);
                      _runDefaultAction(item);
                    },
                  ),
                  for (final action in otherActions)
                    ListTile(
                      leading: Icon(_actionIcon(action)),
                      title: Text(action.label(l10n)),
                      subtitle: action == FileAction.downloadToGallery
                          ? Text(l10n.netDownloadToGalleryPictures)
                          : null,
                      onTap: () {
                        Navigator.pop(ctx);
                        _runAction(item, action);
                      },
                    ),
                  // 相册与下载目录是两条不同的落盘路径，视频两个都保留。
                  // 投屏对音频同样开放（音乐文件也能投送到 DMR，task-21 §3）。
                  if (item.isVideo || item.isAudio) ...[
                    ListTile(
                      leading: const Icon(Icons.cast),
                      title: Text(l10n.dlnaCast),
                      subtitle: Text(l10n.dlnaCastDesc),
                      onTap: () async {
                        Navigator.pop(ctx);
                        await _startDlnaCast(item);
                      },
                    ),
                    if (item.isVideo)
                      ListTile(
                        leading: const Icon(Icons.photo_library_outlined),
                        title: Text(l10n.netDownloadToGallery),
                        subtitle: Text(l10n.netDownloadToGalleryDesc),
                        onTap: () {
                          Navigator.pop(ctx);
                          _downloadToGallery(item);
                        },
                      ),
                  ],
                ],
                Divider(
                  height: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                ListTile(
                  leading: const Icon(Icons.drive_file_rename_outline),
                  title: Text(l10n.rename),
                  onTap: () {
                    Navigator.pop(ctx);
                    _renameItem(item);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.copy_outlined),
                  title: Text(l10n.netCopyTo),
                  onTap: () {
                    Navigator.pop(ctx);
                    _copyOrMove([item], move: false);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.drive_file_move_outline),
                  title: Text(l10n.netMoveTo),
                  onTap: () {
                    Navigator.pop(ctx);
                    _copyOrMove([item], move: true);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                  ),
                  title: Text(l10n.delete),
                  onTap: () {
                    Navigator.pop(ctx);
                    _deleteItem(item);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData _actionIcon(FileAction action) => switch (action) {
    FileAction.cacheMusic => Icons.download_for_offline_outlined,
    FileAction.download => Icons.download,
    FileAction.stream => Icons.play_circle_outline,
    FileAction.readCue => Icons.queue_music_outlined,
    FileAction.scrapeCue => Icons.travel_explore_outlined,
    FileAction.streamMusic => Icons.stream,
    FileAction.viewImage => Icons.image_outlined,
    FileAction.downloadToGallery => Icons.photo_library_outlined,
    FileAction.addToMangaLibrary => Icons.menu_book_outlined,
  };

  /// 复制 / 移动选中的条目到另一个远端文件夹。
  Future<void> _copyOrMove(List<WebDavItem> items, {required bool move}) async {
    final accountId = _accountId;
    if (accountId == null || items.isEmpty) return;
    await copyOrMoveItems(
      context,
      items: items,
      move: move,
      accountId: accountId,
      currentPath: _path,
      onDone: _load,
    );
  }

  /// 视频 / 图片 → 系统相册（与「下载」分开的一条落盘路径）。
  /// 图片走同一条 `enqueueGallery`，MediaStore 按 MIME 落到 Images / Pictures，不写 `.nomedia`。
  Future<void> _downloadToGallery(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final sourceName = _nameFor(accountId);
    final queue = context.read<QueueService>();

    // 检查是否有重复任务
    final blocking = _blockingPublic(sourceName, item.path);

    if (blocking != null) {
      // 有重复任务，弹窗询问
      final l10n = AppLocalizations.of(context)!;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.dupTaskTitle),
          content: Text(l10n.dupTaskBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.dupTaskSkip),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.dupTaskRestart),
            ),
          ],
        ),
      );

      if (confirmed != true || !mounted) return;

      // 确认：重新入队
      try {
        await queue.replacePublic(
          sourceName,
          item.path,
          fileName: item.name,
        );
      } catch (e) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        AppSnack.error(
          context,
          l10n.netEnqueueFailed(QueueService.describeError(e.toString(), l10n)),
        );
      }
      return;
    }

    // 无重复：正常入队
    try {
      await queue.enqueuePublic(sourceName, item.path, fileName: item.name);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      AppSnack.error(
        context,
        l10n.netEnqueueFailed(QueueService.describeError(e.toString(), l10n)),
      );
    }
  }

  Future<void> _startDlnaCast(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null) return;

    final renderer = await DlnaDeviceSheet.show(context);
    if (renderer == null || !mounted) return;

    final cast = context.read<DlnaCastService>();
    await cast.startCast(
      renderer: renderer,
      singleItem: item,
      accountId: accountId,
    );
  }

  Future<void> _createFolder() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx)!.newFolder),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(ctx)!.nameLabel,
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(ctx)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(AppLocalizations.of(ctx)!.create),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty || !mounted) return;
    final parent = _path.endsWith('/') ? _path : '$_path/';
    final path = '$parent$name';
    await runWebDavAction(context, () async {
      await context.read<WebDavService>().createFolder(_accountId!, path);
      await _load();
    });
  }

  /// 用系统文件选择器取本地文件（可多选），按流式上传排进任务队列。
  ///
  /// Android 的 SAF 不给原始路径，平台侧会把它**拷进应用缓存**再由我们读取；
  /// 那份副本随任务走，上传成功即删（见 `_runUpload`），失败留着供重试。
  Future<void> _uploadFile() async {
    final l10n = AppLocalizations.of(context)!;
    final accountId = _accountId;
    if (accountId == null) return;
    final picked = await const PlatformExportService().pickFiles();
    if (!mounted) return;
    if (picked.isEmpty) return; // 用户取消
    final failed = picked.where((f) => !f.ok).toList();
    final okFiles = picked.where((f) => f.ok).toList();
    if (okFiles.isEmpty && failed.isNotEmpty) {
      AppSnack.error(
        context,
        PlatformExportService.describeError(
          failed.first.error ?? 'pickerErr.failed',
          l10n,
        ),
      );
      return;
    }
    final parent = _path.endsWith('/') ? _path : '$_path/';
    final queue = context.read<QueueService>();
    final sourceName = _nameFor(accountId);
    var queued = 0;
    for (final file in okFiles) {
      final localPath = file.path;
      final fileName = file.fileName;
      if (localPath == null ||
          localPath.isEmpty ||
          fileName == null ||
          fileName.isEmpty) {
        continue;
      }
      await queue.enqueue(
        kind: QueueTaskKind.upload,
        sourceName: sourceName,
        remotePath: '$parent$fileName',
        fileName: fileName,
        localPath: localPath,
      );
      queued++;
    }
    if (!mounted) return;
    if (queued == 0) {
      AppSnack.error(context, l10n.pickerErrBadResponse);
      return;
    }
    AppSnack.show(
      context,
      queued == 1 ? l10n.uploadQueued : l10n.uploadQueuedFiles(queued),
    );
  }

  /// 用系统文件夹选择器（SAF document tree）取一个本地文件夹，把其中的
  /// 每个文件按「一文件一任务」排进上传队列，共享同一个 `cacheGroupId`。
  ///
  /// 数量统计与进度估算都建立在队列上：总数 = 清单长度，整体进度 =
  /// 已完成任务数 / 总数；单个文件失败只影响自己的任务，副本留着供重试。
  Future<void> _uploadFolder() async {
    final l10n = AppLocalizations.of(context)!;
    final accountId = _accountId;
    if (accountId == null) return;
    AppSnack.show(context, l10n.uploadFolderPreparing);
    final picked = await const PlatformExportService().pickFolder();
    if (!mounted) return;
    if (picked.cancelled) return;
    if (!picked.ok) {
      AppSnack.error(
        context,
        PlatformExportService.describeError(
          picked.error ?? 'pickerErr.failed',
          l10n,
        ),
      );
      return;
    }
    if (picked.files.isEmpty) {
      AppSnack.show(context, l10n.uploadFolderEmpty);
      return;
    }
    final parent = _path.endsWith('/') ? _path : '$_path/';
    final queue = context.read<QueueService>();
    final sourceName = _nameFor(accountId);
    final groupId = 'folder-${DateTime.now().microsecondsSinceEpoch}';
    var queued = 0;
    for (final file in picked.files) {
      final localPath = file.path;
      final relative = file.relativePath;
      final fileName = file.fileName;
      if (localPath == null ||
          localPath.isEmpty ||
          relative == null ||
          relative.isEmpty ||
          fileName == null ||
          fileName.isEmpty) {
        continue;
      }
      // 相对路径自带所选根文件夹名（如 `photos/2024/cat.jpg`），整棵目录
      // 在远端当前目录下原样落盘。
      await queue.enqueue(
        kind: QueueTaskKind.upload,
        sourceName: sourceName,
        remotePath: '$parent$relative',
        fileName: fileName,
        localPath: localPath,
        cacheGroupId: groupId,
      );
      queued++;
    }
    if (!mounted) return;
    if (queued == 0) {
      AppSnack.error(context, l10n.pickerErrBadResponse);
      return;
    }
    AppSnack.show(context, l10n.uploadQueuedFiles(queued));
  }

  Future<void> _renameItem(WebDavItem item) async {
    final controller = TextEditingController(text: item.name);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx)!.rename),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(ctx)!.netNewName,
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(ctx)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(AppLocalizations.of(ctx)!.confirm),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty || name == item.name || !mounted) return;
    final parent = item.path.substring(0, item.path.lastIndexOf(item.name));
    var newPath = '$parent$name';
    if (item.isDirectory && !newPath.endsWith('/')) newPath = '$newPath/';
    await runWebDavAction(context, () async {
      await context.read<WebDavService>().renamePath(
        _accountId!,
        item.path,
        newPath,
      );
      await _load();
    });
  }

  Future<void> _deleteItem(WebDavItem item) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx)!.netConfirmDeleteTitle),
        content: Text(AppLocalizations.of(ctx)!.netConfirmDeleteMsg(item.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(ctx)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(ctx)!.delete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await runWebDavAction(context, () async {
      await context.read<WebDavService>().deletePath(_accountId!, item.path);
      await _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final accounts = context.watch<AccountsService>();
    final queue = context.watch<QueueService>();
    final player = context.watch<AudioPlayerService>();
    final active = accounts.activeAccount;

    // 壳用 IndexedStack，本页在启动时就挂上。只有用户真正选中网络库
    // 标签才列目录；切走再切回不重新列（刷新仍走下拉按钮 / 账号切换）。
    final shellTab = HomeTabScope.maybeIndexOf(context);
    if (shouldOpenNetworkLibrary(
      shellTab: shellTab,
      alreadyOpened: _openedNetworkTab,
    )) {
      _openedNetworkTab = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _ensureAndLoad();
      });
    }

    // Reload when the active account changed from the one these items came from
    // (e.g. switched in the accounts screen, or from the drawer).
    // 自动重试有上限：连续失败耗尽后停在错误界面，等用户手动「重试」
    // 或网络恢复事件（真机反馈：crypt 源被删后无限重试拖慢运行）。
    // 标签还没打开时不要借这条守卫去列目录——_browsedAccountId 一开始是
    // null，条件会在启动第一帧就成立。
    if (_openedNetworkTab &&
        active != null &&
        _browsedAccountId != active.id &&
        !_loading &&
        _loadFailures < _kMaxLoadFailures) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _stack
          ..clear()
          ..add('/');
        _ensureAndLoad();
      });
    }

    // The system back key is handled through [BackHandlerRegistry] (registered in
    // initState), which the app shell consults before its own fallbacks. Doing it
    // with PopScope here did not work: this screen sits in a nested Navigator
    // inside the shell's own PopScope, and the event never reached our handler.
    return _buildScaffold(accounts, queue, player, active);
  }

  Widget _buildScaffold(
    AccountsService accounts,
    QueueService queue,
    AudioPlayerService player,
    WebDavAccount? active,
  ) {
    final l10n = AppLocalizations.of(context)!;
    // 服务器多起来时菜单别顶到屏幕外：最多半屏，超出部分在里面滚动。
    // 菜单默认会「向下放不下就往上弹」，限高之后基本只会向下展开。
    final menuMaxHeight = MediaQuery.sizeOf(context).height / 2;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        // Always the drawer button: directory navigation is done by the system
        // back key (see BackHandlerRegistry), so the top-left is reserved for the
        // side menu like every other tab.
        leading: const DrawerMenuButton(),
        title: Text(folderDisplayName(_path, rootLabel: l10n.rootFolder)),
        actions: [
          // 新建文件夹按「创建文件夹」能力遮罩（99 §7.2.3 / §7.2.6）：无能力
          // 直接隐藏而非置灰；驱动层的语义错误是第二道防线。
          // 新建文件夹与上传都归到加号下：两者都是「往当前目录添东西」，
          // 分开摆两个图标既占位又容易点错。各自按能力遮罩（99 §7.2.3 /
          // §7.2.6）：没能力的项直接不出现，驱动层的语义错误是第二道防线。
          if (accounts.hasAccounts && (_canCreateFolder || _canUpload))
            PopupMenuButton<String>(
              icon: const Icon(Icons.add),
              tooltip: l10n.addAction,
              onSelected: (value) {
                if (value == 'folder') {
                  unawaited(_createFolder());
                } else if (value == 'upload') {
                  unawaited(_uploadFile());
                } else if (value == 'uploadFolder') {
                  unawaited(_uploadFolder());
                }
              },
              itemBuilder: (ctx) => [
                if (_canCreateFolder)
                  PopupMenuItem(
                    value: 'folder',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.create_new_folder_outlined),
                      title: Text(l10n.newFolder),
                    ),
                  ),
                if (_canUpload)
                  PopupMenuItem(
                    value: 'upload',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.upload_file_outlined),
                      title: Text(l10n.uploadFiles),
                    ),
                  ),
                if (_canUpload)
                  PopupMenuItem(
                    value: 'uploadFolder',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.drive_folder_upload_outlined),
                      title: Text(l10n.uploadFolder),
                    ),
                  ),
              ],
            ),
          IconButton(
            icon: const Icon(Icons.dns_outlined),
            tooltip: l10n.manageServers,
            onPressed: () async {
              await Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const AccountsScreen()));
              if (mounted) await _ensureAndLoad();
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loading ? null : _load,
          ),
        ],
      ),
      body: Column(
        children: [
          if (accounts.hasAccounts)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: DropdownButtonFormField<String>(
                borderRadius: BorderRadius.circular(10),
                // ignore: deprecated_member_use
                value: active?.id,
                // 菜单最多半屏，超出可滚动。
                menuMaxHeight: menuMaxHeight,
                // 选中项撑满按钮宽度：否则长名字会把菜单撑得比按钮宽，
                // 半屏限高后更容易显得不对称。
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.currentServer,
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
                items: accounts.accounts
                    .map(
                      (a) => DropdownMenuItem(
                        value: a.id,
                        // 名称（用户名）so two mounts on the same host are
                        // distinguishable at a glance.
                        child: Text(
                          webDavAccountLabel(a, l10n),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: _onAccountChanged,
              ),
            ),
          Expanded(child: _buildBody(queue, player, active)),
        ],
      ),
    );
  }

  Widget _buildBody(
    QueueService queue,
    AudioPlayerService player,
    WebDavAccount? active,
  ) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  _loadFailures = 0; // 手动重试 = 用户意志，重置上限。
                  _ensureAndLoad();
                },
                child: Text(AppLocalizations.of(context)!.retry),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AccountsScreen()),
                  );
                  if (mounted) await _ensureAndLoad();
                },
                child: Text(AppLocalizations.of(context)!.manageServers),
              ),
            ],
          ),
        ),
      );
    }
    if (_items.isEmpty) {
      return Center(child: Text(AppLocalizations.of(context)!.emptyDirectory));
    }
    final sourceName =
        context.read<AccountsService>().nameForAccount(active?.id ?? '') ?? '';
    return Column(
      children: [
        if (_selecting) _buildSelectionBar(),
        Expanded(
          child: ListView.builder(
            itemCount: _items.length,
            itemBuilder: (context, i) {
              final item = _items[i];
              if (item.isDirectory) {
                return ListTile(
                  leading: _selectionLeading(
                    item,
                    Icon(
                      Icons.folder_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: Text(item.name),
                  trailing: _itemMenuButton(item),
                  onTap: () => _onEntryTap(item),
                  onLongPress: () => _enterSelect(item),
                );
              }
              if (item.isCue) {
                return ListTile(
                  leading: _selectionLeading(
                    item,
                    const Icon(Icons.insert_drive_file_outlined),
                  ),
                  title: Text(item.name),
                  subtitle: MetaText(
                    item.size != null
                        ? _fmtSize(item.size!)
                        : AppLocalizations.of(context)!.cueFile,
                  ),
                  trailing: _itemMenuButton(item),
                  onTap: () => _onEntryTap(item),
                  onLongPress: () => _enterSelect(item),
                );
              }
              if (item.isVideo) {
                final task = sourceName.isEmpty
                    ? null
                    : queue.taskForRemote(sourceName, item.path);
                final saved =
                    task != null &&
                    task.isGallery &&
                    task.status == QueueTaskStatus.completed;
                return ListTile(
                  leading: _selectionLeading(
                    item,
                    Icon(
                      Icons.videocam_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: Text(item.name),
                  subtitle: MetaText(
                    [
                      item.size != null
                          ? _fmtSize(item.size!)
                          : AppLocalizations.of(context)!.netVideo,
                      if (saved)
                        AppLocalizations.of(context)!.locationSystemGallery,
                    ].join(' · '),
                  ),
                  // Videos expose only 播放 here; 下载 appears on long-press
                  // (item menu) or in multi-select mode.
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.play_circle_outline),
                        tooltip: AppLocalizations.of(context)!.playVideo,
                        onPressed: () => _openVideo(item),
                      ),
                      _itemMenuButton(item),
                    ],
                  ),
                  onTap: () => _onEntryTap(item),
                  onLongPress: () => _enterSelect(item),
                );
              }
              if (item.isImage) {
                return ListTile(
                  leading: _selectionLeading(
                    item,
                    Icon(
                      Icons.image_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  title: Text(item.name),
                  subtitle: MetaText(
                    item.size != null
                        ? _fmtSize(item.size!)
                        : AppLocalizations.of(context)!.netImage,
                  ),
                  trailing: _itemMenuButton(item),
                  onTap: () => _onEntryTap(item),
                  onLongPress: () => _enterSelect(item),
                );
              }
              if (!item.isAudio) {
                return ListTile(
                  leading: _selectionLeading(
                    item,
                    const Icon(Icons.insert_drive_file_outlined),
                  ),
                  title: Text(item.name),
                  subtitle: MetaText(
                    item.size != null
                        ? _fmtSize(item.size!)
                        : AppLocalizations.of(context)!.netFile,
                  ),
                  trailing: _itemMenuButton(item),
                  onTap: () => _onEntryTap(item),
                  onLongPress: () => _enterSelect(item),
                );
              }

              final task = sourceName.isEmpty
                  ? null
                  : queue.taskForRemote(sourceName, item.path);
              // Undownloaded + never enqueued → TrackUiState.remote (no chip).
              final state = sourceName.isEmpty
                  ? TrackUiState.remote
                  : queueTrackUiState(
                      queue: queue,
                      cache: context.read<CacheService>(),
                      sourceName: sourceName,
                      remotePath: item.path,
                      playingRemotePath: player.currentRemotePath,
                      playingSourceName: player.currentSourceName,
                    );
              return ListTile(
                leading: _selectionLeading(
                  item,
                  Icon(
                    state == TrackUiState.playing
                        ? Icons.equalizer
                        : Icons.audiotrack,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(item.name),
                subtitle: MetaText(
                  item.size != null
                      ? _fmtSize(item.size!)
                      : AppLocalizations.of(context)!.netAudio,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Only show after user-initiated queue / download / ready / play.
                    if (state != TrackUiState.remote)
                      TrackStatusChip(
                        state: state,
                        progress: task?.status == QueueTaskStatus.active
                            ? task?.progress
                            : null,
                      ),
                    _itemMenuButton(item),
                  ],
                ),
                onTap: () => _onEntryTap(item),
                onLongPress: () => _enterSelect(item),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Checkbox shown in multi-select mode, otherwise the entry's own icon.
  Widget _selectionLeading(WebDavItem item, Widget icon) {
    if (!_selecting) return icon;
    final selected = _selection.contains(_itemKey(item));
    return Icon(
      selected ? Icons.check_circle : Icons.circle_outlined,
      color: selected
          ? AppColors.accent
          : Theme.of(context).colorScheme.outline,
    );
  }

  /// Overflow button opening the per-item menu (rename / delete / download).
  /// Long-press now enters multi-select, so the menu lives on this button.
  Widget _itemMenuButton(WebDavItem item) {
    if (_selecting) return const SizedBox.shrink();
    return IconButton(
      icon: const Icon(Icons.more_vert),
      tooltip: AppLocalizations.of(context)!.moreActions,
      onPressed: () => _showItemMenu(item),
    );
  }

  /// 点按一行：多选中就切换勾选，否则执行这个条目的默认动作。
  void _onEntryTap(WebDavItem item) {
    if (_selecting) {
      setState(() => _selection = _selection.toggle(_itemKey(item)));
      return;
    }
    _activateItem(item);
  }

  /// 长按一行进入多选，并把这一行选上。
  void _enterSelect(WebDavItem item) {
    setState(() {
      _selection = _selection.enter(
        _itemKey(item),
        selectOnly: _items.map(_itemKey),
      );
    });
  }

  /// 工具栏那个按钮：不是全选就全选，已经是全选就只取消全选（留在多选里）。
  void _toggleSelectAll() {
    setState(
      () => _selection = _selection.toggleSelectAll(_items.map(_itemKey)),
    );
  }

  /// 多选工具栏。
  ///
  /// 交互约定（本分支修正）：**左边的按钮就是那个按钮**。
  /// - 一进入多选不显示任何叉号：用户好不容易选了几项，旁边杵一个「关闭」
  ///   只会让人误触。
  /// - 选定数打满（计数器对比，不看按钮按过没有）时，它变成叉号，作用是
  ///   **取消全选**，不是退出多选——退出多选交给系统返回键。
  /// - 任何一次手动取消都会把计数打回去，按钮随即变回「全选」。
  ///
  /// 动作：缓存音乐收音频、下载收一切（两条线都走 [_cacheMusic] / [_download]），
  /// 复制 / 移动对任意条目都可选。
  Widget _buildSelectionBar() {
    final items = _selectedItems;
    final folders = items.where((e) => e.isDirectory).toList();
    final files = items.where((e) => !e.isDirectory).toList();
    final allSelected = _selection.isAllSelected;
    // 缓存音乐：选中里只要有音频、或有文件夹（文件夹由后端扫一遍才知道里面
    // 有什么）就可用。下载是基本功能，选中任何东西都可用。
    final canCacheMusic =
        folders.isNotEmpty ||
        files.any(
          (e) =>
              e.category == FileCategory.music ||
              e.category == FileCategory.cue,
        );
    // 加入漫画库：与「缓存音乐」同构的一条线。选中里只要有漫画单文件、
    // 或有文件夹（文件夹由后端递归扫出其中的漫画）就可用。
    final canAddToManga = folders.isNotEmpty || files.any((e) => e.isComic);
    final canDownload = items.isNotEmpty;
    return SelectionToolbar(
      children: [
        // 只在「计数打满」时出现的叉号：它是取消全选，不是关闭界面。
        if (allSelected)
          IconButton(
            tooltip: AppLocalizations.of(context)!.cancelSelection,
            onPressed: _toggleSelectAll,
            icon: const Icon(Icons.deselect),
          )
        else
          IconButton(
            tooltip: AppLocalizations.of(context)!.selectAll,
            onPressed: _items.isEmpty ? null : _toggleSelectAll,
            icon: const Icon(Icons.select_all),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            AppLocalizations.of(context)!.netSelectedCount(items.length),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        // 「缓存音乐」与「下载」是两条独立的线，文件夹与文件混选时都在。
        //
        // 两个按钮各自是**一个**功能，界面不再分「文件夹那条路 / 文件那条
        // 路」：选中的文件夹与文件一起交给 _queueSelection，扫描、去重、入队
        // 全在后端。
        //
        // 缓存音乐：音频文件直接入队，文件夹由后端递归扫出其中的音频（随后
        // ingest 进音乐库）。
        //
        // 下载是基本功能：不挑个数、不挑类型，文件夹递归全下——音频、视频、
        // CUE 都照下，不跳过任何东西。
        IconButton(
          tooltip: AppLocalizations.of(context)!.cacheMusic,
          onPressed: canCacheMusic
              ? () => _cacheMusicSelection(folders, files)
              : null,
          icon: const Icon(Icons.library_music_outlined),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.mediaScanAction,
          onPressed: canCacheMusic
              ? () => unawaited(_scanSelection(folders, files))
              : null,
          icon: const Icon(Icons.manage_search_outlined),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.mangaAddComic,
          onPressed: canAddToManga
              ? () => unawaited(_ingestComicSelection(folders, files))
              : null,
          icon: const Icon(Icons.menu_book_outlined),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.download,
          onPressed: canDownload
              ? () => _downloadSelection(folders, files)
              : null,
          icon: const Icon(Icons.download),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.netCopyTo,
          onPressed: items.isEmpty
              ? null
              : () => _copyOrMove(items, move: false),
          icon: const Icon(Icons.copy_outlined),
        ),
        IconButton(
          tooltip: AppLocalizations.of(context)!.netMoveTo,
          onPressed: items.isEmpty
              ? null
              : () => _copyOrMove(items, move: true),
          icon: const Icon(Icons.drive_file_move_outline),
        ),
      ],
    );
  }

  List<String> _mangaImageExts(SettingsService settings) => [
    ...settings.fileTypes.imageExtensions,
    ...kMangaImageExtensions,
  ];

  Future<void> _scanComicContainers(WebDavItem folder) async {
    final accountId = _accountId;
    if (accountId == null || !folder.isDirectory) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final webDav = context.read<WebDavService>();
    final mangaLib = context.read<MangaLibraryService>();
    try {
      final settings = context.read<SettingsService>();
      final hits = await listComicContainersRecursive(
        webDav: webDav,
        accountId: accountId,
        rootPath: folder.path,
        walk: settings.mangaScanWalkOptions,
        comicExtensions: settings.fileTypes.comicExtensions,
      );
      if (hits.isEmpty) {
        if (!mounted) return;
        AppSnack.show(context, l10n.mangaNoComicsInFolder);
        return;
      }
      final queue = context.read<QueueService>();
      var n = 0;
      for (final hit in hits) {
        final draft = MangaLibraryService.draftForComicFile(
          sourceName: sourceName,
          remotePath: hit.path,
          fileName: hit.name,
        );
        final created = await mangaLib.upsertFromDraft(draft);
        // Queue the scrape rather than running it inline: the row appears
        // immediately and the queue shows the progress. Range reads only, so
        // the archive itself is never downloaded.
        await queue.enqueue(
          kind: QueueTaskKind.mangaScrape,
          sourceName: sourceName,
          remotePath: hit.path,
          fileName: hit.name,
          mangaId: created.id,
        );
        n++;
      }
      if (!mounted) return;
      AppSnack.show(context, l10n.mangaBatchIngestDone(n));
    } catch (e) {
      if (!mounted) return;
      AppSnack.error(
        context,
        QueueService.describeError(e.toString(), l10n),
      );
    }
  }

  Future<void> _createMangaMerged(WebDavItem folder) async {
    final accountId = _accountId;
    if (accountId == null || !folder.isDirectory) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsService>();
    final queue = context.read<QueueService>();
    try {
      // Metadata first, listing later: the sheet opens without touching the
      // server and the recursive walk happens inside the queue task.
      final draft = MangaLibraryService.draftForMergedImages(
        sourceName: sourceName,
        folderPath: folder.path,
        folderName: folder.name,
        pageRelPaths: const [],
      );
      if (!mounted) return;
      final confirmed = await showMangaIngestConfirmSheet(
        context,
        draft: draft,
      );
      if (confirmed == null || !mounted) return;
      await queue.enqueue(
        kind: QueueTaskKind.mangaBuild,
        sourceName: sourceName,
        remotePath: folder.path,
        fileName: folder.name,
        payload: MangaBuildPayload(
          mode: MangaBuildMode.merged,
          accountId: accountId,
          sourceName: sourceName,
          remotePath: folder.path,
          folderName: folder.name,
          title: confirmed.title,
          author: confirmed.author,
          seriesTitle: confirmed.seriesTitle,
          includeSubdirs: settings.mangaCreateSubdirs,
          maxDepth: settings.mangaCreateMaxDepth,
          maxEntries: settings.mangaCreateWalkOptions.maxEntries,
          imageExtensions: _mangaImageExts(settings),
        ).toJson(),
      );
      if (!mounted) return;
      AppSnack.show(context, l10n.mangaBuildQueued);
    } catch (e) {
      if (!mounted) return;
      AppSnack.error(
        context,
        QueueService.describeError(e.toString(), l10n),
      );
    }
  }

  Future<void> _createMangaPerDir(WebDavItem folder) async {
    final accountId = _accountId;
    if (accountId == null || !folder.isDirectory) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsService>();
    final queue = context.read<QueueService>();
    try {
      // The count is unknown until the worker walks, so this confirm is
      // static: it only guards against a mistaken tap on a huge folder.
      final go = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.mangaBuildPerDirTitle),
          content: Text(
            l10n.mangaBuildPerDirBody(settings.mangaCreateMaxDepth),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.mangaConfirmSave),
            ),
          ],
        ),
      );
      if (go != true || !mounted) return;
      await queue.enqueue(
        kind: QueueTaskKind.mangaBuild,
        sourceName: sourceName,
        remotePath: folder.path,
        fileName: folder.name,
        payload: MangaBuildPayload(
          mode: MangaBuildMode.perDir,
          accountId: accountId,
          sourceName: sourceName,
          remotePath: folder.path,
          folderName: folder.name,
          title: folder.name,
          includeSubdirs: settings.mangaCreateSubdirs,
          maxDepth: settings.mangaCreateMaxDepth,
          maxEntries: settings.mangaCreateWalkOptions.maxEntries,
          imageExtensions: _mangaImageExts(settings),
        ).toJson(),
      );
      if (!mounted) return;
      AppSnack.show(context, l10n.mangaBuildQueued);
    } catch (e) {
      if (!mounted) return;
      AppSnack.error(
        context,
        QueueService.describeError(e.toString(), l10n),
      );
    }
  }

  /// 多选「加入漫画库」：文件夹递归扫出漫画单文件，单文件用自己的一份草稿，
  /// 合起来一次性建立并刮削，只报一次结果。
  ///
  /// 音乐那条线把「缓存」与「扫描」分成两个按钮，是因为音乐必须先把文件拉到
  /// 本地才有标签可读；漫画的建立只读文件名（[MangaLibraryService
  /// .draftForComicFile]），元数据与封面交给随后的 Range 刮削，所以一个按钮
  /// 就够，也就没有再拆一个「扫描漫画」。
  Future<void> _ingestComicSelection(
    List<WebDavItem> folders,
    List<WebDavItem> files,
  ) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final accounts = context.read<AccountsService>();
    final sourceName = accounts.accountById(accountId)?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsService>();
    final webDav = context.read<WebDavService>();
    final mangaLib = context.read<MangaLibraryService>();
    final queue = context.read<QueueService>();
    try {
      final targets = <({String path, String name})>[
        for (final f in files)
          if (f.isComic) (path: f.path, name: f.name),
      ];
      for (final folder in folders) {
        final hits = await listComicContainersRecursive(
          webDav: webDav,
          accountId: accountId,
          rootPath: folder.path,
          comicExtensions: settings.fileTypes.comicExtensions,
          walk: settings.mangaScanWalkOptions,
        );
        targets.addAll([for (final h in hits) (path: h.path, name: h.name)]);
      }
      if (targets.isEmpty) {
        if (!mounted) return;
        AppSnack.show(context, l10n.mangaNoComicsInFolder);
        return;
      }
      // 选中的文件夹里可能已经含了同时被选中的单文件，按路径去重。
      final seen = <String>{};
      var n = 0;
      for (final t in targets) {
        if (!seen.add(t.path)) continue;
        final draft = MangaLibraryService.draftForComicFile(
          sourceName: sourceName,
          remotePath: t.path,
          fileName: t.name,
        );
        final created = await mangaLib.upsertFromDraft(draft);
        // 与单文件入口、文件夹扫描一致：建立完入队刮削。
        await queue.enqueue(
          kind: QueueTaskKind.mangaScrape,
          sourceName: sourceName,
          remotePath: t.path,
          fileName: t.name,
          mangaId: created.id,
        );
        n++;
      }
      if (!mounted) return;
      AppSnack.show(context, l10n.mangaBatchIngestDone(n));
    } catch (e) {
      if (!mounted) return;
      AppSnack.error(
        context,
        QueueService.describeError(e.toString(), l10n),
      );
    }
  }

  Future<void> _ingestComicFile(WebDavItem item) async {
    final accountId = _accountId;
    if (accountId == null || item.isDirectory) return;
    if (!item.isComic) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final mangaLib = context.read<MangaLibraryService>();

    // Already imported: this tap is an open, not a second import.
    final existing = mangaLib.mangaById(
      mangaIdForRemote(sourceName, normalizeRemotePath(item.path)),
    );
    if (existing != null) {
      await _openImportedManga(existing);
      return;
    }

    // Not in library: CUE-like preview with Range parse, then scrape or
    // direct-read. Batch / multi-select keep enqueueing manga_scrape.
    final preview = await showMangaComicPreviewSheet(
      context: context,
      accountId: accountId,
      remotePath: item.path,
      fileName: item.name,
    );
    if (preview == null || !mounted) return;

    try {
      switch (preview.action) {
        case MangaComicPreviewAction.directRead:
          await _directReadComic(
            item: item,
            accountId: accountId,
            sourceName: sourceName,
            preview: preview,
          );
          return;
        case MangaComicPreviewAction.scrape:
          await _commitParsedComicIngest(
            item: item,
            accountId: accountId,
            sourceName: sourceName,
            preview: preview,
          );
          return;
        case MangaComicPreviewAction.scrapeFallback:
          final draft = MangaLibraryService.draftForComicFile(
            sourceName: sourceName,
            remotePath: item.path,
            fileName: item.name,
          );
          final created = await mangaLib.upsertFromDraft(draft);
          await context.read<QueueService>().enqueue(
            kind: QueueTaskKind.mangaScrape,
            sourceName: sourceName,
            remotePath: item.path,
            fileName: item.name,
            mangaId: created.id,
          );
          await _queueMangaCacheIfNeeded(created, accountId: accountId);
          if (!mounted) return;
          AppSnack.show(context, l10n.mangaScrapeQueued);
          return;
      }
    } catch (e) {
      if (!mounted) return;
      AppSnack.error(
        context,
        QueueService.describeError(e.toString(), l10n),
      );
    }
  }

  /// Write Range-parsed ComicInfo / pages / cover into the manga library.
  /// Does not enqueue `manga_scrape`.
  Future<void> _commitParsedComicIngest({
    required WebDavItem item,
    required String accountId,
    required String sourceName,
    required MangaComicPreviewResult preview,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final mangaLib = context.read<MangaLibraryService>();
    final settings = context.read<SettingsService>();
    final cache = context.read<CacheService>();

    final stem = item.name.contains('.')
        ? item.name.substring(0, item.name.lastIndexOf('.'))
        : item.name;
    final info = preview.info;
    final draft = MangaIngestDraft(
      sourceName: sourceName,
      remotePath: normalizeRemotePath(item.path),
      title: (info?.title != null && info!.title!.trim().isNotEmpty)
          ? info.title!.trim()
          : stem,
      author: info?.writer,
      seriesTitle: info?.series,
      volume: info?.volume,
      chapterNumber: info?.number,
      format: mangaFormatForFileName(item.name),
      pageRelPaths: preview.imageEntryNames,
      coverRelpath: preview.imageEntryNames.isEmpty
          ? null
          : preview.imageEntryNames.first,
    );
    final created = await mangaLib.upsertFromDraft(draft);
    if (preview.coverBytes != null && preview.coverBytes!.isNotEmpty) {
      final wrote = await writeMangaCoverThumb(
        cache: cache,
        mangaId: created.id,
        bytes: preview.coverBytes!,
        thumbSize: settings.mangaCoverThumbSizePx,
      );
      if (wrote) {
        await mangaLib.setCoverState(created.id, 2);
      }
    }
    await _queueMangaCacheIfNeeded(created, accountId: accountId);
    if (!mounted) return;
    AppSnack.show(context, l10n.mangaIngestDone);
  }

  /// Open the reader for a CBZ that is not in the manga library.
  Future<void> _directReadComic({
    required WebDavItem item,
    required String accountId,
    required String sourceName,
    required MangaComicPreviewResult preview,
  }) async {
    final stem = item.name.contains('.')
        ? item.name.substring(0, item.name.lastIndexOf('.'))
        : item.name;
    final info = preview.info;
    final manga = Manga(
      id: mangaIdForRemote(sourceName, normalizeRemotePath(item.path)),
      sourceName: sourceName,
      remotePath: normalizeRemotePath(item.path),
      title: (info?.title != null && info!.title!.trim().isNotEmpty)
          ? info.title!.trim()
          : stem,
      author: info?.writer,
      series: info?.series,
      volume: info?.volume,
      chapterNumber: info?.number,
      pageCount: preview.imageEntryNames.length,
      format: MangaFormat.cbz,
      updatedAt: DateTime.now(),
    );
    if (!mounted) return;
    await openMangaReader(context, manga, persistLibrary: false);
  }

  /// Opens an already imported book the way the read mode asks for.
  ///
  /// Whole-archive mode queues the download — the reader would otherwise sit on
  /// a progress bar until the file lands; every other mode streams on demand.
  Future<void> _openImportedManga(Manga manga) async {
    if (await _queueMangaCacheIfNeeded(manga, accountId: _accountId)) return;
    if (!mounted) return;
    await openMangaReader(context, manga);
  }

  /// Queues the whole-archive download when the read mode wants one and the
  /// archive is not on disk yet. Returns whether a task was queued.
  Future<bool> _queueMangaCacheIfNeeded(
    Manga manga, {
    required String? accountId,
  }) async {
    if (accountId == null || !mounted) return false;
    if (manga.format == MangaFormat.images) return false;
    if (context.read<SettingsService>().mangaReadMode != MangaReadMode.cache) {
      return false;
    }
    final cache = context.read<CacheService>();
    if (cache.hasLocalMangaFile(
      manga.remotePath,
      sourceName: manga.sourceName,
    )) {
      return false;
    }
    await context.read<QueueService>().enqueue(
      kind: QueueTaskKind.mangaCache,
      sourceName: manga.sourceName,
      remotePath: manga.remotePath,
      fileName: manga.title,
      mangaId: manga.id,
    );
    if (mounted) {
      AppSnack.show(context, AppLocalizations.of(context)!.mangaCacheQueued);
    }
    return true;
  }

  /// 刮削：先统计再入队 TaskKind.scan（增量：路径已在库则跳过）。
  Future<void> _scanSelection(
    List<WebDavItem> folders,
    List<WebDavItem> files,
  ) async {
    final accountId = _accountId;
    if (accountId == null) return;
    final accounts = context.read<AccountsService>();
    final account = accounts.accountById(accountId);
    final sourceName = account?.name;
    if (sourceName == null || sourceName.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final queue = context.read<QueueService>();

    final roots = <WebDavItem>[
      ...folders,
      ...files.where(
        (e) =>
            e.category == FileCategory.music || e.category == FileCategory.cue,
      ),
    ];
    if (roots.isEmpty) {
      AppSnack.show(context, l10n.netNoNewAudio);
      return;
    }

    // No walk here. The worker lists each root and fans the result out into one
    // unit task per track, so this sheet closes immediately and the queue shows
    // per-track rows instead of a single opaque group.
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.mediaScanConfirmTitle),
        content: Text(l10n.mediaScanConfirmBodyFolder),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.mediaScanStart),
          ),
        ],
      ),
    );
    if (go != true || !context.mounted) return;

    var queued = 0;
    for (final root in roots) {
      await queue.enqueueScan(
        sourceName: sourceName,
        remotePath: root.path,
        fileName: root.name,
      );
      queued++;
    }
    if (context.mounted) {
      AppSnack.show(context, l10n.mediaScanQueued(queued));
      _exitSelect();
    }
  }

  /// 缓存音乐：把选中内容里的音频收进缓存，随后 ingest 进音乐库。
  ///
  /// 文件夹由**后端**递归扫描，与选中的音频文件合并、按路径去重后统一入队。
  Future<void> _cacheMusicSelection(
    List<WebDavItem> folders,
    List<WebDavItem> files,
  ) => _queueSelection(
    folders,
    files,
    target: QueueTarget.cache,
    busyText: AppLocalizations.of(context)!.netCachingMusic,
    emptyText: AppLocalizations.of(context)!.netNoNewAudio,
  );

  /// 下载：把选中内容落系统下载目录。
  ///
  /// 基本功能，**不挑类型**（音频、视频、CUE 都照下），文件夹同样由后端递归
  /// 扫描。与「缓存音乐」是两条独立的线：同一批内容两个都点，就会各排一遍。
  Future<void> _downloadSelection(
    List<WebDavItem> folders,
    List<WebDavItem> files,
  ) => _queueSelection(
    folders,
    files,
    target: QueueTarget.public,
    busyText: AppLocalizations.of(context)!.netEnqueueing,
    emptyText: AppLocalizations.of(context)!.netNothingDownloadable,
  );

  /// 两条线共用的排队流程。
  ///
  /// 选中的文件先占位，文件夹再递归展开、按路径去重；随后逐个入队。public
  /// 目标先收集会阻塞的重复项，用户确认后走 `replace_public` 原子替换。
  Future<void> _queueSelection(
    List<WebDavItem> folders,
    List<WebDavItem> files, {
    required QueueTarget target,
    required String busyText,
    required String emptyText,
  }) async {
    final accountId = _accountId;
    if (accountId == null || (folders.isEmpty && files.isEmpty)) return;
    final sourceName = _nameFor(accountId);
    final queue = context.read<QueueService>();
    final webDav = context.read<WebDavService>();
    AppSnack.show(context, busyText);
    try {
      final pending = <String, String>{};
      for (final file in files) {
        pending.putIfAbsent(file.path, () => file.name);
      }
      var failed = 0;
      Object? firstError;
      for (final folder in folders) {
        try {
          final items = await webDav.collectFilesRecursive(
            accountId,
            folder.path,
          );
          for (final item in items) {
            pending.putIfAbsent(item.path, () => item.name);
          }
        } catch (e) {
          // 一个文件夹扫不动不该拖垮其余的。
          failed++;
          firstError ??= e;
        }
      }

      var ok = 0;
      var duplicates = 0;
      final duplicateEntries = <({String path, String name})>[];
      for (final entry in pending.entries) {
        if (target == QueueTarget.cache) {
          if (await queue.ensureQueued(
            sourceName,
            entry.key,
            fileName: entry.value,
          )) {
            ok++;
          }
        } else if (_blockingPublic(sourceName, entry.key) != null) {
          duplicates++;
          duplicateEntries.add((path: entry.key, name: entry.value));
        } else {
          await queue.enqueuePublic(
            sourceName,
            entry.key,
            fileName: entry.value,
          );
          ok++;
        }
      }

      if (!mounted) return;
      if (failed > 0 && ok == 0 && pending.isEmpty && firstError != null) {
        // 一个都没读到，通常是凭证 / 网络问题，按错误弹窗处理更好定位。
        await showWebDavErrorDialog(context, firstError);
        return;
      }

      // 如果有重复任务，询问用户是否全部重新进行
      if (target != QueueTarget.cache && duplicates > 0) {
        final l10n = AppLocalizations.of(context)!;
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.dupTaskTitle),
            content: Text(l10n.dupTaskBatchBody(duplicates)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.dupTaskSkip),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.dupTaskRestartAll),
              ),
            ],
          ),
        );

        if (confirmed == true && mounted) {
          for (final entry in duplicateEntries) {
            try {
              await queue.replacePublic(
                sourceName,
                entry.path,
                fileName: entry.name,
              );
              ok++;
            } catch (e) {
              failed++;
              firstError ??= e;
            }
          }
        }
      }

      // 显示结果
      if (!mounted) return;
      final parts = <String>[];
      if (ok > 0) {
        parts.add(AppLocalizations.of(context)!.netEnqueuedCount(ok));
      }
      if (failed > 0) {
        parts.add(
          AppLocalizations.of(context)!.netEnqueueFailedFolders(failed),
        );
      }
      AppSnack.show(
        context,
        parts.isEmpty
            ? emptyText
            : parts.join(AppLocalizations.of(context)!.netJoinSep),
      );
    } catch (e) {
      if (!mounted) return;
      await showWebDavErrorDialog(context, e);
    }
  }

  String _fmtSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
