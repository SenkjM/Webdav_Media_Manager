import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/account_capabilities.dart';
import '../models/file_type_config.dart';
import '../models/rust_wdmm_vfs.dart';
import '../models/webdav_account.dart';
import '../models/webdav_item.dart';
import '../models/webdav_stream.dart';
import 'accounts_service.dart';
import 'wdmm_vfs.dart';
import 'wdmm_vfs/driver_registry.dart';
import 'resumable_download.dart';
import 'rust_core_service.dart';
import 'rust_proxy_bridge.dart';
import 'settings_service.dart';

/// 云盘 provider 的应用内入口（99 §7）。
///
/// 阶段 1（首个驱动 `baidu_netdisk`）：
/// - [registerAccounts] 按 providerType 实例化驱动（凭证 / 配置走
///   AccountsService 的 secure storage 通道）；
/// - 下载 / 流式走「直链 + 必需头」（worker 的 raw_url + raw_url_headers 语义）；
/// - 上传 / 云端写同步按 99 §7.2.1 **永久禁用**（显式报语义，不是静默失败）；
/// - 未接入驱动的类型在注册时跳过（启动不崩），对应方法抛 [UnsupportedError]。
///
/// [WebDavItem] 保留为网络库展示模型：驱动返回的 [CloudFileItem] 由
/// [_toWebDavItem] 适配，UI 层无感知。
class CloudDriveService extends ChangeNotifier {
  CloudDriveService({required AccountsService accounts, SettingsService? settings})
    : _accounts = accounts,
      _settings = settings;

  final AccountsService _accounts;

  /// Optional: when present, the proxy A/B switch comes from user settings.
  final SettingsService? _settings;

  /// accountId → 驱动实例。只含云盘账号。
  final Map<String, WdmmVfs> _drivers = {};

  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 120),
      followRedirects: true,
      validateStatus: (s) => s != null && s < 400,
    ),
  );

  /// B1 step 4：所有 provider（含 webdav）都进 CloudDriveService，
  /// 通过 Rust FFI 统一路由。旧义"webdav 之外才是云盘"已废弃——
  /// 请勿用本方法区分"driverConfig 格式 vs 密码格式"，
  /// 那类判断直接写 `providerType == 'webdav'`。
  static bool isCloudType(String providerType) => true;

  /// 该账号是否由本服务接管（WebDavService 分流缝调用）。
  bool handles(String accountId) {
    final a = _accounts.accountById(accountId);
    return a != null && isCloudType(a.providerType);
  }

  /// 账号能力遮罩：WebDAV 用账号里用户配置的位，云盘按类型静态表。
  int capabilitiesFor(String accountId) {
    final a = _accounts.accountById(accountId);
    if (a == null) return AccountCaps.list;
    if (a.providerType == 'webdav') {
      return AccountCaps.forWebdav(a.capabilities);
    }
    // 云盘：优先运行时能力（crypt 随源映射并剥 write，99 §7.5），
    // 回落驱动静态表；未注册类型保守只给列出。
    final runtime = _drivers[accountId]?.runtimeCapabilities;
    if (runtime != null) return runtime;
    return wdmmVfsSpec(a.providerType)?.capabilities ?? AccountCaps.list;
  }

  /// 账号是否具备某能力位（UI 按钮遮罩用，99 §7.2.3 / §7.2.6）。
  bool can(String accountId, int cap) =>
      AccountCaps.has(capabilitiesFor(accountId), cap);

  /// 启动 / 账号变更时登记云盘账号（AppState.registerAllAccounts 调用）。
  ///
  /// **配置没变就不重建驱动**：启动、每次进出账号页 / 网络库 / 同步页都会调到
  /// 这里，而重建会丢掉驱动内部的 path→id 缓存、直链解析缓存与连接池（表现为
  /// 浏览深层目录时重复解析、播放中途重新解析直链）。判据是整批指纹（见
  /// [cloudAccountSignature]）：账号集合、账号侧字段或任一账号的驱动配置变了，
  /// 就**整批**重建——这样包装驱动（crypt）缓存的源视图也绝不会指向被换掉的
  /// 旧驱动实例。
  ///
  /// 配置缺失或类型未接入时跳过该账号（启动不崩），表单保存后会重新注册。
  Future<void> registerAccounts(Iterable<WebDavAccount> accounts) async {
    final wanted = <WebDavAccount>[];
    final ids = <String>{};
    final cfgs = <String, Map<String, dynamic>?>{};
    final fresh = <String, String>{};
    for (final a in accounts) {
      wanted.add(a);
      ids.add(a.id);
      final cfg = await _accounts.loadDriverConfig(a.id);
      cfgs[a.id] = cfg;
      fresh[a.id] = cloudAccountSignature(a, cfg);
    }
    final batch = cloudRegistrationSignature(fresh);
    if (_registrationComplete && batch == _registeredBatch) {
      // 账号集合与配置都没变：保住每个驱动实例（连同它的缓存 / 连接池）。
      // 什么都不用通知——没有变化就没有需要重绘的东西。
      return;
    }
    final replaced = <WdmmVfs>[];
    var complete = true;
    for (final a in wanted) {
      try {
        // Core must have the account row before the driver can be instantiated.
        // If missing, upsert from memory — fail hard if that also fails.
        final coreAccount = RustCoreService.accountGet(a.id);
        if (coreAccount == null || coreAccount == 'null' ||
            coreAccount.startsWith('error:')) {
          await _accounts.ensureAccountInCore(a.id); // throws on error
          // Verify the row actually landed.
          final check = RustCoreService.accountGet(a.id);
          if (check == null || check == 'null' || check.startsWith('error:')) {
            throw StateError(
              '[cloud] Account ${a.id} still absent from Core after upsert',
            );
          }
        }
        final old = _drivers[a.id];
        final driver = _createDriver(a, cfgs[a.id]);
        if (old != null && !identical(old, driver)) replaced.add(old);
        _drivers[a.id] = driver;
      } on WdmmVfsException catch (e) {
        complete = false;
        final old = _drivers.remove(a.id);
        if (old != null) replaced.add(old);
        if (kDebugMode) debugPrint('[cloud] 跳过账号 ${a.name}：$e');
      }
    }
    _drivers.removeWhere((id, driver) {
      if (ids.contains(id)) return false;
      replaced.add(driver);
      return true;
    });
    // 被换掉的驱动实例在这里释放自己持有的跨请求资源（默认无操作）。
    for (final d in replaced) {
      unawaited(d.dispose());
    }
    _registeredBatch = batch;
    _registrationComplete = complete;
    notifyListeners();
  }

  /// 上次登记时的整批指纹；[registerAccounts] 用它判断「要不要重建」。
  String? _registeredBatch;

  /// 上次登记是否**每个**账号都成功建了驱动。有失败就每次都重建（等于重试）。
  bool _registrationComplete = false;

  /// 账号列表 / 下拉里显示的类型名。
  ///
  /// 先问驱动要**运行时**类型名（包装驱动的类型名取决于它包住的源，静态表
  /// 表达不了，如「百度网盘 Crypt」），驱动答不上来再回落 spec 的静态名。
  String typeLabelFor(WebDavAccount a) {
    final runtime = _drivers[a.id]?.runtimeTypeLabel;
    if (runtime != null && runtime.isNotEmpty) return runtime;
    return wdmmVfsSpec(a.providerType)?.displayName ?? a.providerType;
  }

  /// Tokens for active Rust proxy stream registrations owned by this service.
  /// Cleaned up in [dispose] — each token corresponds to a MustProxy playback
  /// session registered through `wdmm_proxy_register_account`.
  final List<String> _accountStreamTokens = [];

  @override
  void dispose() {
    // Unregister all active account-stream slots from the Rust proxy.
    for (final t in _accountStreamTokens) {
      RustCoreService.proxyUnregister(t);
    }
    _accountStreamTokens.clear();
    for (final d in _drivers.values) {
      unawaited(d.dispose());
    }
    _drivers.clear();
    super.dispose();
  }

  WdmmVfs _createDriver(WebDavAccount a, Map<String, dynamic>? cfg) {
    // B1 step 4: webdav has no Dart WdmmVfsSpec (no form verify needed — Rust
    // webdav driver authenticates directly with Basic creds from Core), so it
    // short-circuits straight to the FFI wrapper before the spec null-check.
    if (a.providerType == 'webdav') {
      return RustWdmmVfs(a);
    }
    final spec = wdmmVfsSpec(a.providerType);
    if (spec == null) {
      throw WdmmVfsException('err.unknownDriverType|${a.providerType}');
    }
    // Phase 2.3: all cloud drivers now go through wdmm-core FFI via RustWdmmVfs.
    // Dart driver constructors (spec.create) are no longer used.
    return RustWdmmVfs(a);
  }

  /// 表单保存前的真连校验（99 §7.3.1：能换到 access_token 才保存）。
  /// 失败原样抛 [WdmmVfsException]，由表单展示给用户。
  ///
  /// [config] 在校验期间会被**就地修改**（mutated in-place）：Rust 驱动 OAuth 换到的
  /// access_token / drive_id / refresh_token 等令牌通过 token_patches 写回 config，
  /// 这样调用方在校验成功后直接把 config 传给 saveDriverConfig，Core 库里存的
  /// credentials 就已包含完整令牌，重启后可直接重建 driver（I2+aliyun drive_id）。
  Future<void> verifyNewAccount(
    WebDavAccount account,
    Map<String, dynamic> config,
  ) async {
    // 真连校验是一次网络 FFI（Rust 内部 block_on），留在 UI isolate 上会让
    // 表单在账号不可达时整页冻死，因此放到 worker isolate 上跑。
    final providerType = account.providerType;
    final configJson = jsonEncode(config);
    final raw = await RustCoreService.runOffMain<String?>(
      () => RustCoreService.accountVerify(providerType, configJson),
    );
    if (raw == null) {
      throw WdmmVfsException('err.ffiUnavailable');
    }
    if (raw.startsWith('error:')) {
      throw WdmmVfsException(raw.substring(6));
    }
    final result = jsonDecode(raw) as Map<String, dynamic>;
    final patches = result['token_patches'] as Map<String, dynamic>?;
    if (patches != null && patches.isNotEmpty) {
      config.addAll(patches);
    }
  }

  /// 该账号的驱动；未接入返回 null。
  WdmmVfs? driverFor(String accountId) => _drivers[accountId];

  /// 账号状态标签（会员 / 带宽等小 Chip，账号列表展示）。
  /// 驱动已实现 [WdmmVfs.statusTags] 就转调；WebDAV 与未接入类型返回空。
  /// 失败静默返回空，绝不阻塞账号列表。
  Future<List<AccountStatusTag>> statusTagsFor(String accountId) async {
    final driver = _drivers[accountId];
    if (driver == null) return const [];
    try {
      return await driver.statusTags();
    } catch (_) {
      return const [];
    }
  }

  /// 远程路径（浏览根）拼接：account.remotePath + path。
  /// 空根视为 `/`；两侧各留一个 `/`。
  static String joinRemotePath(WebDavAccount account, String path) {
    final root = WebDavAccount.normalizeRemotePath(account.remotePath);
    final p = path.startsWith('/') ? path : '/$path';
    if (root == '/') return p;
    return '$root$p';
  }

  // --- 对外方法（与 WebDavService 同形，分流缝的接对面） ---

  /// WebDAV 的 ping / readDir 探活：云盘侧等价于驱动登录态校验。
  Future<bool> testConnection(String accountId) async {
    final driver = _drivers[accountId];
    if (driver == null) return false;
    try {
      await driver.init();
      return true;
    } on WdmmVfsException {
      return false;
    }
  }

  Future<List<WebDavItem>> listDirectory(
    String accountId,
    String path, {
    FileTypeConfig? fileTypes,
  }) async {
    final driver = _requireDriver(accountId);
    final types = fileTypes ?? FileTypeConfig();
    final account = _requireAccount(accountId);
    final remote = joinRemotePath(account, path);
    final files = await driver.list(remote);
    // Keep [WebDavItem.path] relative to the account's file-source root. The
    // UI feeds these paths back into this service, and every public method
    // applies [joinRemotePath] exactly once; building them from [remote] (which
    // already contains the source root) made the root prepend itself again on
    // every navigation level (`/dav` + `/dav/sub` -> `/dav/dav/sub`).
    final items = <WebDavItem>[
      for (final f in files) _toWebDavItem(f, path, types),
    ];
    items.sort((a, b) {
      if (a.isDirectory != b.isDirectory) {
        return a.isDirectory ? -1 : 1;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return items;
  }

  /// 直链下载：driver.get() → rawUrl + 必需头 → dio 流式落盘。
  Future<void> downloadToFile(
    String accountId,
    String remotePath,
    File localFile, {
    void Function(int received, int total)? onProgress,
    CancelToken? cancelToken,
    int resumeFrom = 0,
    void Function(CloudDownloadMode mode)? onMode,
    int? expectedRemoteSize,
    DateTime? expectedRemoteModified,
    void Function(int size, DateTime? modified)? onIdentity,
  }) async {
    final item = await _fileWithLink(accountId, remotePath);
    await localFile.parent.create(recursive: true);
    onIdentity?.call(item.size, item.modified);
    final identityChanged =
        (expectedRemoteSize != null && expectedRemoteSize != item.size) ||
        (expectedRemoteModified != null &&
            item.modified != null &&
            expectedRemoteModified != item.modified);
    if (identityChanged && await localFile.exists()) {
      await localFile.delete();
      resumeFrom = 0;
    }
    if (resumeFrom > item.size && await localFile.exists()) {
      await localFile.delete();
      resumeFrom = 0;
    }
    if (item.rawUrl != null) {
      onMode?.call(CloudDownloadMode.direct);
    } else {
      onMode?.call(CloudDownloadMode.cryptRange);
    }
    if (item.rawUrl == null) {
      // MustProxy（crypt，99 §7.5）：解密流在 Core 内按大区间块直接落盘，
      // Dart 不接收文件字节、不 base64、不填内存缓冲。续传由 resumeFrom 交给
      // Core 追加写；crypt 的区间读取按 64 KiB 块边界精确解密，不重下前面的块。
      // 大小未知时拒绝下载：整包/分块的判定依赖密文总长，未知大小会被误当成
      // 「源回了整包」，静默产出损坏的空文件比明确报错糟糕得多。
      if (item.size <= 0) {
        throw WdmmVfsException('err.downloadSizeUnknown|${item.name}');
      }
      final canResume = resumeFrom > 0 && item.size > resumeFrom;
      final remote = _remote(accountId, remotePath);
      final total = item.size;
      var lastName = canResume ? resumeFrom : 0;
      Timer? ticker;
      if (onProgress != null) {
        ticker = Timer.periodic(const Duration(milliseconds: 200), (_) {
          final got = localFile.existsSync() ? localFile.lengthSync() : lastName;
          if (got != lastName) {
            lastName = got;
            onProgress(got, total);
          }
        });
      }
      try {
        final result = await RustCoreService.runOffMain<String?>(
          () => RustCoreService.accountDownloadToFile(
            accountId,
            remote,
            localFile.path,
            resumeFrom: canResume ? resumeFrom : 0,
          ),
        );
        if (result == null) {
          throw WdmmVfsException('FFI unavailable');
        }
        if (result.startsWith('error:')) {
          throw WdmmVfsException(result.substring(6));
        }
      } finally {
        ticker?.cancel();
      }
      if (cancelToken?.isCancelled ?? false) {
        if (localFile.existsSync()) await localFile.delete();
        throw WdmmVfsException('err.downloadCancelled');
      }
      onProgress?.call(total, total);
      return;
    }
    await downloadResumable(
      _dio,
      item.rawUrl!,
      item.rawHeaders ?? const <String, String>{},
      localFile,
      resumeFrom: resumeFrom,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
  }

  Future<Uint8List> readAsBytes(String accountId, String remotePath) async {
    final item = await _fileWithLink(accountId, remotePath);
    if (item.rawUrl == null) {
      final driver = _requireDriver(accountId);
      final out = BytesBuilder();
      await for (final chunk in driver.openContent(remotePath)) {
        out.add(chunk);
      }
      return out.toBytes();
    }
    final res = await _dio.get<List<int>>(
      item.rawUrl!,
      options: Options(
        responseType: ResponseType.bytes,
        headers: item.rawHeaders,
      ),
    );
    return Uint8List.fromList(res.data ?? <int>[]);
  }

  /// 云端字节写入：转调驱动 uploadStream 原语。调用前需确认账号有 AccountCaps.write。
  Future<void> writeBytes(
    String accountId,
    String remotePath,
    Uint8List data,
  ) async {
    final driver = _requireDriver(accountId);
    await driver.uploadStream(
      _remote(accountId, remotePath),
      Stream.value(data),
      data.length,
    );
  }

  /// 文件上传：Core 读本地文件、加密（crypt 包装）并 PUT，Dart 不搬字节。
  /// 调用方需先查 AccountCaps.write。
  Future<void> writeFromFile(
    String accountId,
    String remotePath,
    String localPath, {
    void Function(int count, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final file = File(localPath);
    final plainSize = file.lengthSync();
    final remote = _remote(accountId, remotePath);
    final result = await RustCoreService.runOffMain<String?>(
      () => RustCoreService.accountUploadFromFile(accountId, remote, localPath),
    );
    if (result == null) {
      throw WdmmVfsException('FFI unavailable');
    }
    if (result.startsWith('error:')) {
      throw WdmmVfsException(result.substring(6));
    }
    onProgress?.call(plainSize, plainSize);
  }

  /// 幂等建目录：转调驱动 ensureDirectory 原语。调用方需先查 AccountCaps.write 或 mkdir。
  Future<void> ensureDirectory(String accountId, String path) async {
    final driver = _requireDriver(accountId);
    await driver.ensureDirectory(_remote(accountId, path));
  }

  /// 新建文件夹：mkdir 已从「写入」拆为独立能力位（99 §7.2.3 / §7.3.2）。
  /// 已落地驱动（baidu）真实现；UI 按能力位遮罩，无该位的驱动在驱动层抛错。
  Future<void> createFolder(String accountId, String path) async {
    final driver = _requireDriver(accountId);
    await driver.mkdir(_remote(accountId, path));
  }

  Future<void> deletePath(String accountId, String path) async {
    final driver = _requireDriver(accountId);
    await driver.remove(_remote(accountId, path));
  }

  Future<void> renamePath(
    String accountId,
    String oldPath,
    String newPath, {
    bool overwrite = false,
  }) async {
    final driver = _requireDriver(accountId);
    await driver.rename(
      _remote(accountId, oldPath),
      _remote(accountId, newPath),
    );
  }

  Future<void> copyPath(
    String accountId,
    String oldPath,
    String newPath,
  ) async {
    final driver = _requireDriver(accountId);
    final dst = _remote(accountId, newPath);
    await driver.copy(
      _remote(accountId, oldPath),
      cloudDirname(dst),
      cloudBasename(dst),
    );
  }

  Future<void> movePath(
    String accountId,
    String oldPath,
    String newPath,
  ) async {
    final driver = _requireDriver(accountId);
    final dst = _remote(accountId, newPath);
    await driver.move(
      _remote(accountId, oldPath),
      cloudDirname(dst),
      cloudBasename(dst),
    );
  }

  /// 异步流式源：driver.get() → 直链 + 头；后缀判定与 WebDAV 版一致。
  /// TEMPORARY A/B switch: direct-link videos currently bypass the local
  /// proxy so the libmpv read-ahead setting can be measured on its own.
  /// MustProxy drivers (crypt) still need the proxy and keep using it.
  /// Direct-link videos only use it when the user enables it in
  ///「设置 → 文件源 → 本地代理」（默认关闭）。
  bool get proxyDirectLinkVideoEnabled =>
      _settings?.proxyDirectLinkVideoEnabled ?? false;

  Future<WebDavStreamSource?> resolveStreamSource({
    required String remotePath,
    required String name,
    required String accountId,
    StreamKind? kind,
  }) async {
    final streamKind =
        kind ??
        (FileTypeConfig().categoryFor(name) == FileCategory.music
            ? StreamKind.music
            : StreamKind.video);
    final item = await _fileWithLink(accountId, remotePath);
    final raw = item.rawUrl;
    if (raw == null) {
      // MustProxy 驱动（拿不到直链，内容得由驱动自己解出来，99 §7.5）：
      // media_kit 只认 URL，交给 Rust 代理按 1 MiB 分块取。大小未知时回不了
      // Content-Length，明确拒绝。
      //
      // 必须让 Rust 自己按 account_id 建驱动并逐块 get_content_range
      // （wdmm_proxy_register_account）。Dart 回调路径会把「请求的整个
      // Range」（无 Range 头时就是整文件）一次性读进制表再跨 isolate 传回，
      // 大文件必然超时/爆内存，播放器只报 fail to open。
      if (item.size <= 0) {
        throw WdmmVfsException('err.streamSizeUnknown|$name');
      }
      return _proxyStreamSource(
        accountId: accountId,
        remotePath: remotePath,
        name: name,
        kind: streamKind,
        size: item.size,
      );
    }
    // Direct-link video playback is proxied only when the user enables it in
    //「设置 → 文件源 → 本地代理」(default: off). MustProxy drivers (crypt)
    // always go through the proxy — they cannot play without it.
    //
    // Why the switch exists (measured on one NAS file):
    // libmpv 的 demuxer 只读小块（实测 8–32 KiB）。同一 NAS 文件上按 Range
    // 读取的吞吐：8 KiB 0.6 MiB/s、32 KiB 1.9、64 KiB 5.7、1 MiB 44、
    // 4 MiB 68 MiB/s —— 小请求完全被往返延迟支配。seek 后 mpv 只有约 1 s
    // 的预读窗口，用几十 KiB 的请求回填跟不上 6 Mbps，日志里表现为每
    // 0.4 s 一次 `Enter buffering (100% -> 66%)`，即「seek 后持续卡顿」。
    // 走本地代理后，libmpv 的小 Range 由 Rust 按 1 MiB 块向 NAS 取并留在
    // 字节缓存里，本地命中是内存拷贝；seek 预取也直接预热这份缓存。
    // 音频/字幕仍用直链（音频码率低，小请求足够）。
    if (proxyDirectLinkVideoEnabled &&
        streamKind == StreamKind.video &&
        item.size > 0) {
      return _proxyStreamSource(
        accountId: accountId,
        remotePath: remotePath,
        name: name,
        kind: streamKind,
        size: item.size,
      );
    }
    return WebDavStreamSource(
      uri: raw,
      headers: item.rawHeaders ?? const {},
      name: name,
      remotePath: remotePath,
      accountId: accountId,
      kind: streamKind,
      size: item.size,
    );
  }

  /// Register [remotePath] with the in-process Rust proxy and return the
  /// loopback URL media_kit can play.
  ///
  /// The proxy resolves the driver by account id and serves byte ranges from
  /// the process-wide block cache, so libmpv's many small reads never pay the
  /// per-request round trip of the remote server.
  WebDavStreamSource _proxyStreamSource({
    required String accountId,
    required String remotePath,
    required String name,
    required StreamKind kind,
    required int size,
  }) {
    final proxyPort = RustProxyBridge.start(bindMode: 'loopback');
    if (proxyPort == null) {
      throw StateError('[cloud] Rust proxy could not be started');
    }
    final reply = RustCoreService.proxyRegisterAccount(
      accountId: accountId,
      remotePath: remotePath,
      name: name,
      size: size,
    );
    if (reply == null || reply.startsWith('error:')) {
      throw StateError(
        '[cloud] wdmm_proxy_register_account failed for "$remotePath": $reply',
      );
    }
    final reg = jsonDecode(reply) as Map<String, dynamic>;
    final token = reg['token'] as String;
    final host = (reg['host'] as String?) ?? '127.0.0.1';
    final port = reg['port'] as int;
    final pathTemplate = reg['path_template'] as String;
    _accountStreamTokens.add(token);
    return WebDavStreamSource(
      uri: 'http://$host:$port$pathTemplate',
      headers: const {},
      name: name,
      remotePath: remotePath,
      accountId: accountId,
      kind: kind,
      size: size,
      viaProxy: true,
    );
  }

  // --- 内部 ---


  String _notReady(String accountId) {
    final a = _accounts.accountById(accountId);
    return 'err.driverNotReady|${a?.providerType ?? accountId}';
  }

  String _remote(String accountId, String path) {
    return joinRemotePath(_requireAccount(accountId), path);
  }

  /// 取文件条目。rawUrl 可能为 null（crypt 等 MustProxy 驱动，99 §7.5），
  /// 由调用方决定走直链还是 openContent。
  Future<CloudFileItem> _fileWithLink(
    String accountId,
    String remotePath,
  ) async {
    final driver = _requireDriver(accountId);
    return driver.get(_remote(accountId, remotePath));
  }

  WebDavAccount _requireAccount(String accountId) {
    final a = _accounts.accountById(accountId);
    if (a == null) {
      throw StateError('err.cloudAccountMissing|$accountId');
    }
    return a;
  }

  WdmmVfs _requireDriver(String accountId) {
    final driver = _drivers[accountId];
    if (driver == null) {
      throw UnsupportedError(_notReady(accountId));
    }
    return driver;
  }

  /// worker FileItem → 网络库展示模型。目录条目永远没有 rawUrl。
  ///
  /// [parentPath] is **account-relative** (the same value the caller passed to
  /// [listDirectory]), never the source-root-joined remote path — see the
  /// comment in [listDirectory].
  WebDavItem _toWebDavItem(
    CloudFileItem f,
    String parentPath,
    FileTypeConfig types,
  ) {
    final itemPath = relativeItemPath(parentPath, f.name, isDirectory: f.isDir);
    return WebDavItem(
      name: f.name,
      path: itemPath,
      isDirectory: f.isDir,
      size: f.size,
      modified: f.modified,
      category: f.isDir ? FileCategory.other : types.categoryFor(f.name),
    );
  }

  /// Item path relative to the account's file-source root.
  ///
  /// The source root is only ever applied by [joinRemotePath]; everything the
  /// UI keeps (and feeds back) must stay relative, otherwise navigating one
  /// level down prepends the root twice (`/dav` + `/dav/sub` = `/dav/dav/sub`).
  @visibleForTesting
  static String relativeItemPath(
    String parentPath,
    String name, {
    required bool isDirectory,
  }) {
    var parent = parentPath.trim();
    if (parent.isEmpty) parent = '/';
    if (!parent.startsWith('/')) parent = '/$parent';
    while (parent.length > 1 && parent.endsWith('/')) {
      parent = parent.substring(0, parent.length - 1);
    }
    final itemPath = parent == '/' ? '/$name' : '$parent/$name';
    if (isDirectory && !itemPath.endsWith('/')) return '$itemPath/';
    return itemPath;
  }
}

/// 单个账号「驱动看到的配置」指纹：账号侧字段（类型 / 名字 / 浏览根）+ 驱动
/// 配置全量（键排序，与写入顺序无关）。
///
/// 用途是判断「这次登记与上次有没有区别」（[CloudDriveService.registerAccounts]）
/// ——没区别就不重建驱动，保住驱动内部的 path→id 缓存、直链解析缓存与连接池。
/// 因此这里**不能**漏字段：漏掉的字段会让用户名下的改动「看起来没变」，
/// 驱动继续用旧配置（例如改了源账号却还连着旧源）。纯函数，便于单测。
String cloudAccountSignature(WebDavAccount a, Map<String, dynamic>? cfg) {
  final b = StringBuffer()
    ..write(a.providerType)
    ..write('\u0000')
    ..write(a.name)
    ..write('\u0000')
    ..write(a.remotePath)
    ..write('\u0001');
  if (cfg != null) {
    final keys = cfg.keys.toList()..sort();
    for (final k in keys) {
      b
        ..write(k)
        ..write('\u0002')
        ..write(cfg[k])
        ..write('\u0003');
    }
  }
  return b.toString();
}

/// 整批指纹：账号 id + 各自指纹，**按 id 排序**（与账号遍历顺序无关）。
String cloudRegistrationSignature(Map<String, String> signatures) {
  final ids = signatures.keys.toList()..sort();
  final b = StringBuffer();
  for (final id in ids) {
    b
      ..write(id)
      ..write('\u0004')
      ..write(signatures[id])
      ..write('\u0005');
  }
  return b.toString();
}
