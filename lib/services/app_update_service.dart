import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

/// Parse AliDNS' JSON DoH answer (`https://223.5.5.5/resolve?name=…&type=A`).
///
/// Returns the IPv4 literals from `Answer[]` when `Status == 0`; anything else
/// (bad JSON, non-zero status, AAAA/other records) is ignored so the caller can
/// fall back to the platform resolver.
@visibleForTesting
List<String> parseAliDnsAnswer(String body) {
  Object? decoded;
  try {
    decoded = jsonDecode(body);
  } catch (_) {
    return const [];
  }
  if (decoded is! Map) return const [];
  final status = decoded['Status'];
  if (status is int && status != 0) return const [];
  final answers = decoded['Answer'];
  if (answers is! List) return const [];
  final ips = <String>[];
  for (final answer in answers) {
    if (answer is! Map) continue;
    if (answer['type'] != 1) continue;
    final data = answer['data'];
    if (data is! String) continue;
    final ip = data.trim();
    if (InternetAddress.tryParse(ip) == null) continue;
    ips.add(ip);
  }
  return ips;
}

/// Checks releases. It is deliberately manual: nothing calls [check] except
/// the About action.
///
/// The Worker is the channel-aware path. GitHub is only a fallback: its list
/// endpoint ignores `type=`, so a fallback must not be treated as a channel
/// result. It fetches the single newest release and the UI points at the
/// releases page.
///
/// * [UpdateChannel.stable] — the latest non-prerelease. Tag `vX.Y.Z`.
/// * [UpdateChannel.preview] — the newest prerelease. Tag `vX.Y.Z-<versionCode>`.
class AppUpdateService {
  AppUpdateService({Dio? dio, MethodChannel? channel})
    : _dio = dio ?? Dio(),
      _channel = channel ?? const MethodChannel(_channelName) {
    // Dio has no default timeouts: a dead DNS answer / blackholed Cloudflare
    // route would leave the "checking" dialog spinning forever. Keep the
    // eventual failure prompt so the UI can show a human message.
    _dio.options
      ..connectTimeout = const Duration(seconds: 10)
      ..receiveTimeout = const Duration(seconds: 20);
  }

  static const _channelName = 'com.senkjm.media_manager/app';

  /// Cloudflare Worker proxy URL. Primary path — avoids GitHub API rate limits.
  static const _updateBaseUrl = 'https://update.senkjm.top';

  /// GitHub API direct URL. Fallback only: no `type=` filter, newest release.
  static const _githubReleasesUrl =
      'https://api.github.com/repos/SenkjM/Webdav_Media_Manager/releases';

  static const releasesPageUrl =
      'https://github.com/SenkjM/Webdav_Media_Manager/releases';

  static String workerUrl(UpdateChannel channel) => switch (channel) {
    UpdateChannel.stable => '$_updateBaseUrl/release?channel=stable',
    UpdateChannel.preview => '$_updateBaseUrl/release?channel=preview',
  };

  /// Newest release only. GitHub ignores `type=`, so this is not a channel.
  static String githubLatestUrl() => '$_githubReleasesUrl?per_page=1';

  final Dio _dio;
  final MethodChannel _channel;

  /// Download path only. GitHub release assets are served from
  /// `github.com` → `release-assets.githubusercontent.com`, and on some
  /// networks the platform resolver fails for those hosts while the rest of
  /// the internet still works ("Failed host lookup: 'github.com'"). The
  /// client below resolves the host itself (system resolver, then AliDNS over
  /// DoH) and pins the TLS connection to the resolved IPv4 with the correct
  /// SNI, which keeps certificate validation intact.
  late final Dio _downloadDio = _buildDownloadDio();
  final Map<String, _DnsCacheEntry> _dnsCache = {};

  static const _dnsCacheTtl = Duration(minutes: 10);
  static const _dohEndpoint = 'https://223.5.5.5/resolve';

  Dio _buildDownloadDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 60),
        followRedirects: true,
      ),
    );
    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: _buildDownloadClient,
    );
    return dio;
  }

  HttpClient _buildDownloadClient() {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10)
      ..idleTimeout = const Duration(seconds: 15);
    client.connectionFactory = (uri, proxyHost, proxyPort) {
      return Future<ConnectionTask<Socket>>.value(
        ConnectionTask.fromSocket<Socket>(_openPinned(uri), () {}),
      );
    };
    return client;
  }

  /// Connect to [uri]'s host by pinned IP, wrapped in TLS for https.
  Future<Socket> _openPinned(Uri uri) async {
    final host = uri.host;
    final port = uri.hasPort
        ? uri.port
        : (uri.scheme == 'https' ? 443 : 80);
    final ips = await _resolveHost(host);
    Object? lastError;
    for (final ip in ips.take(3)) {
      Socket? raw;
      try {
        raw = await Socket.connect(
          ip,
          port,
          timeout: const Duration(seconds: 4),
        );
        if (uri.scheme != 'https') return raw;
        return await SecureSocket.secure(
          raw,
          host: host,
          supportedProtocols: const ['http/1.1'],
        );
      } catch (e) {
        lastError = e;
        raw?.destroy();
      }
    }
    // Pinned attempts failed: let the platform resolver have the last word so
    // a working system DNS is never made worse by this fallback.
    try {
      if (uri.scheme == 'https') {
        return await SecureSocket.connect(
          host,
          port,
          timeout: const Duration(seconds: 6),
        );
      }
      return await Socket.connect(host, port, timeout: const Duration(seconds: 6));
    } catch (e) {
      lastError ??= e;
    }
    throw lastError is SocketException
        ? lastError
        : SocketException('connect $host:$port failed: $lastError');
  }

  Future<List<InternetAddress>> _resolveHost(String host) async {
    final cached = _dnsCache[host];
    if (cached != null &&
        DateTime.now().difference(cached.at) < _dnsCacheTtl) {
      return cached.ips;
    }
    try {
      final system = await InternetAddress.lookup(
        host,
        type: InternetAddressType.IPv4,
      ).timeout(const Duration(seconds: 3));
      if (system.isNotEmpty) return _cacheHost(host, system);
    } catch (_) {
      // Fall through to DoH.
    }
    try {
      final doh = await _dohLookup(host);
      if (doh.isNotEmpty) return _cacheHost(host, doh);
    } catch (e) {
      debugPrint('[update] DoH lookup for $host failed: $e');
    }
    return const [];
  }

  List<InternetAddress> _cacheHost(String host, List<InternetAddress> ips) {
    _dnsCache[host] = _DnsCacheEntry(ips: ips, at: DateTime.now());
    return ips;
  }

  Future<List<InternetAddress>> _dohLookup(String host) async {
    final response = await _dio.get<String>(
      _dohEndpoint,
      queryParameters: {'name': host, 'type': 'A'},
      options: Options(
        responseType: ResponseType.plain,
        headers: const {'Accept': 'application/dns-json'},
        connectTimeout: const Duration(seconds: 4),
        receiveTimeout: const Duration(seconds: 6),
      ),
    );
    return [
      for (final ip in parseAliDnsAnswer(response.data ?? ''))
        InternetAddress(ip),
    ];
  }

  Future<UpdateCheckResult> check({
    CancelToken? cancelToken,
    UpdateChannel channel = UpdateChannel.stable,
  }) async {
    if (kIsWeb || !Platform.isAndroid) return const UpdateCheckUnsupported();
    final package = await PackageInfo.fromPlatform();
    final native = await _installInfo();
    if (native.packageName != 'com.senkjm.media_manager') {
      return const UpdateCheckUnsupported();
    }

    // Worker knows the channel. GitHub's list endpoint ignores type=, so a
    // failed Worker call must not be compared as if it were that channel.
    final failures = StringBuffer();
    final workerRaw = await _getPlain(workerUrl(channel), cancelToken, failures);
    if (workerRaw != null) {
      return _resultFromChannel(
        workerRaw,
        channel: channel,
        package: package,
        abis: native.abis,
      );
    }
    final githubRaw = await _getPlain(githubLatestUrl(), cancelToken, failures);
    if (githubRaw == null || githubRaw.isEmpty) {
      // Neither the Worker nor the GitHub fallback produced a document: on a
      // phone this is almost always DNS / blocked edge, not a bad response.
      throw UpdateCheckNetworkError(
        'worker and github fallback both unreachable\n$failures',
      );
    }
    final latest = _firstRelease(githubRaw);
    return UpdateCheckGithubFallback(
      latestName: latest?.name ?? '',
      releasesUrl: latest?.htmlUrl ?? releasesPageUrl,
    );
  }

  /// GET a JSON document, retrying transient mobile-network failures once.
  ///
  /// DNS / connect errors on phones are usually transient (Wi-Fi↔cellular
  /// switch, IPv6 route not ready right after resume, Cloudflare edge blocked
  /// for one network); one retry turns most of them into a working check and
  /// the failure reason is collected for the logcat trail.
  Future<String?> _getPlain(
    String url,
    CancelToken? cancelToken,
    StringBuffer failures,
  ) async {
    const attempts = 2;
    for (var attempt = 1; attempt <= attempts; attempt++) {
      try {
        final response = await _dio.get<String>(
          url,
          options: Options(
            responseType: ResponseType.plain,
            headers: const {
              'Accept': 'application/json',
              'X-GitHub-Api-Version': '2022-11-28',
            },
          ),
          cancelToken: cancelToken,
        );
        final data = response.data;
        if (data == null || data.isEmpty) return null;
        return data;
      } on DioException catch (e) {
        if (CancelToken.isCancel(e)) return null;
        final status = e.response?.statusCode;
        final transient =
            status == null &&
            (e.type == DioExceptionType.connectionError ||
                e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.unknown);
        final reason = status != null
            ? 'HTTP $status'
            : '${e.type.name}: ${e.message ?? e.error ?? 'unknown'}';
        failures.writeln('$url -> $reason (attempt $attempt)');
        debugPrint('[update] GET $url attempt $attempt/$attempts failed: $reason');
        if (!transient || attempt == attempts) return null;
        await Future<void>.delayed(const Duration(milliseconds: 400));
      }
    }
    return null;
  }

  UpdateCheckResult _resultFromChannel(
    String raw, {
    required UpdateChannel channel,
    required PackageInfo package,
    required List<String> abis,
  }) {
    final release = _firstRelease(raw);
    if (release == null) {
      throw StateError('No ${channel.name} release found');
    }
    final verdict = compareUpdate(
      channel: channel,
      localVersionName: package.version,
      localBuildNumber: package.buildNumber,
      remote: release,
    );
    switch (verdict) {
      case UpdateVerdict.channelMismatch:
        return UpdateCheckChannelMismatch(channel);
      case UpdateVerdict.current:
        return UpdateCheckUpToDate(AppVersion.parse(package.version));
      case UpdateVerdict.newer:
        final asset = release.pickApk(abis);
        if (asset == null) return UpdateCheckNoCompatibleApk(release);
        return UpdateCheckAvailable(release, asset);
    }
  }

  UpdateRelease? _firstRelease(String raw) {
    final decoded = jsonDecode(raw);
    final map = switch (decoded) {
      List(isNotEmpty: true) when decoded.first is Map =>
        Map<String, dynamic>.from(decoded.first as Map),
      Map() => Map<String, dynamic>.from(decoded),
      _ => null,
    };
    if (map == null) return null;
    return UpdateRelease.tryParse(map);
  }

  Future<bool> openUrl(String url) async {
    if (kIsWeb) return false;
    if (Platform.isAndroid) {
      final opened = await _channel.invokeMethod<bool>('openUrl', {'url': url});
      return opened ?? false;
    }
    try {
      if (Platform.isWindows) {
        await Process.run('cmd', ['/c', 'start', '', url]);
      } else if (Platform.isMacOS) {
        await Process.run('open', [url]);
      } else if (Platform.isLinux) {
        await Process.run('xdg-open', [url]);
      } else {
        return false;
      }
      return true;
    } on ProcessException {
      return false;
    }
  }

  Future<File> download(
    UpdateAsset asset, {
    ValueChanged<double>? onProgress,
    Directory? targetDirectory,
  }) async {
    final root = targetDirectory ?? await getTemporaryDirectory();
    final dir = Directory('${root.path}${Platform.pathSeparator}updates');
    await dir.create(recursive: true);
    final safeName = asset.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final target = File('${dir.path}${Platform.pathSeparator}$safeName');

    // github.com is the host mobile networks most often fail to resolve or
    // route, while api.github.com and the signed blob host usually work. Try
    // the API asset URL first, then the browser URL, each once with the system
    // resolver and once with the DoH-pinned client; two rounds in total.
    final urls = <String>[
      if (asset.apiUrl != null && asset.apiUrl!.isNotEmpty) asset.apiUrl!,
      if (asset.url.isNotEmpty) asset.url,
    ];
    if (urls.isEmpty) {
      throw const UpdateDownloadError('release has no downloadable asset URL');
    }
    DioException? lastError;
    for (var round = 0; round < 2; round++) {
      for (final url in urls) {
        for (final pinned in [false, true]) {
          if (await target.exists()) await target.delete();
          final dio = pinned ? _downloadDio : _dio;
          try {
            await dio.download(
              url,
              target.path,
              onReceiveProgress: (received, total) {
                if (total > 0) onProgress?.call(received / total);
              },
              options: Options(
                headers: const {'Accept': 'application/octet-stream'},
                receiveTimeout: const Duration(seconds: 60),
                connectTimeout: const Duration(seconds: 10),
              ),
            );
            if (await target.exists() && await target.length() > 0) {
              break;
            }
            throw DioException(
              requestOptions: RequestOptions(path: url),
              type: DioExceptionType.unknown,
              message: 'download produced an empty file',
            );
          } on DioException catch (e) {
            lastError = e;
            onProgress?.call(0);
            debugPrint(
              '[update] download $url (${pinned ? 'pinned' : 'system'}) '
              'failed: ${_describeDownloadFailure(e)}',
            );
          }
        }
        if (await target.exists() && await target.length() > 0) break;
      }
      if (await target.exists() && await target.length() > 0) break;
      onProgress?.call(0);
      await Future<void>.delayed(Duration(milliseconds: 700 * (round + 1)));
    }

    if (!await target.exists() || await target.length() <= 0) {
      throw UpdateDownloadError(
        lastError == null
            ? 'APK download did not produce a file'
            : _describeDownloadFailure(lastError),
      );
    }
    final expected = asset.sha256;
    if (expected != null) {
      final actual = (await sha256.bind(target.openRead()).first).toString();
      if (actual.toLowerCase() != expected.toLowerCase()) {
        await target.delete();
        throw const UpdateDownloadError('APK SHA-256 mismatch');
      }
    }
    return target;
  }

  static String _describeDownloadFailure(DioException e) {
    final status = e.response?.statusCode;
    if (status != null) return 'HTTP $status for ${e.requestOptions.uri.host}';
    return '${e.type.name} for ${e.requestOptions.uri.host}: '
        '${e.message ?? e.error ?? 'unknown'}';
  }

  Future<UpdateInstallResult> install(File apk) async {
    if (kIsWeb || !Platform.isAndroid) return UpdateInstallResult.unsupported;
    final raw = await _channel.invokeMapMethod<String, dynamic>('installApk', {
      'path': apk.path,
    });
    return UpdateInstallResult.fromWire(raw?['state'] as String?);
  }

  Future<void> openInstallPermissionSettings() async {
    if (kIsWeb || !Platform.isAndroid) return;
    await _channel.invokeMethod<void>('openInstallPermissionSettings');
  }

  Future<_InstallInfo> _installInfo() async {
    final raw = await _channel.invokeMapMethod<String, dynamic>(
      'updateInstallInfo',
    );
    return _InstallInfo(
      packageName: raw?['packageName'] as String? ?? '',
      abis: (raw?['abis'] as List<dynamic>? ?? const []).cast<String>(),
    );
  }
}

/// Thrown when no update endpoint could be read at all (DNS / connect / TLS).
///
/// The UI maps it to a localized "check failed, check your network" message:
/// the raw Dio text (`Failed host lookup: …`) is not actionable for users, and
/// it used to be shown verbatim.
class UpdateCheckNetworkError implements Exception {
  const UpdateCheckNetworkError(this.detail);

  final String detail;

  @override
  String toString() => 'UpdateCheckNetworkError: $detail';
}

/// The update APK could not be fetched (DNS/connect/TLS/HTTP failure), as
/// opposed to a broken release document. The UI shows a localized message and
/// the detail goes to logcat under the `[update]` prefix.
class UpdateDownloadError implements Exception {
  const UpdateDownloadError(this.detail);

  final String detail;

  @override
  String toString() => 'UpdateDownloadError: $detail';
}

class _DnsCacheEntry {
  const _DnsCacheEntry({required this.ips, required this.at});

  final List<InternetAddress> ips;
  final DateTime at;
}

sealed class UpdateCheckResult {
  const UpdateCheckResult();
}

class UpdateCheckAvailable extends UpdateCheckResult {
  const UpdateCheckAvailable(this.release, this.asset);
  final UpdateRelease release;
  final UpdateAsset asset;
}

class UpdateCheckUpToDate extends UpdateCheckResult {
  const UpdateCheckUpToDate(this.version);
  final AppVersion version;
}

class UpdateCheckNoCompatibleApk extends UpdateCheckResult {
  const UpdateCheckNoCompatibleApk(this.release);
  final UpdateRelease release;
}

class UpdateCheckUnsupported extends UpdateCheckResult {
  const UpdateCheckUnsupported();
}

/// Worker returned a release for the other channel. Do not call that "up to
/// date": a stable buildCode can be lower than the installed preview code.
class UpdateCheckChannelMismatch extends UpdateCheckResult {
  const UpdateCheckChannelMismatch(this.channel);
  final UpdateChannel channel;
}

/// Worker was unreachable. [latestName] is GitHub's newest release, not a
/// channel result. [releasesUrl] opens the releases page.
class UpdateCheckGithubFallback extends UpdateCheckResult {
  const UpdateCheckGithubFallback({
    required this.latestName,
    required this.releasesUrl,
  });
  final String latestName;
  final String releasesUrl;
}

enum UpdateVerdict { newer, current, channelMismatch }

/// Channel-aware compare. A preview request must not treat a stable release as
/// current just because its synthetic buildCode is smaller.
UpdateVerdict compareUpdate({
  required UpdateChannel channel,
  required String localVersionName,
  required String localBuildNumber,
  required UpdateRelease remote,
}) {
  final wantsPreview = channel == UpdateChannel.preview;
  if (remote.isPrerelease != wantsPreview) {
    return UpdateVerdict.channelMismatch;
  }
  final localCode = int.tryParse(localBuildNumber);
  if (localCode != null) {
    return remote.buildCode > localCode
        ? UpdateVerdict.newer
        : UpdateVerdict.current;
  }
  final local = AppVersion.parse(localVersionName);
  return remote.version.compareTo(local) > 0
      ? UpdateVerdict.newer
      : UpdateVerdict.current;
}

enum InstalledEdition { stable, preview }

/// Prod builds: a versionCode other than the stable formula, or a
/// `vX.Y.Z-<code>` name, is a preview. Stable tags are `vX.Y.Z` with code
/// `major*1e8 + minor*1e6 + patch*1e4`.
InstalledEdition editionFromVersion({
  required String versionName,
  required String buildNumber,
}) {
  final code = int.tryParse(buildNumber);
  AppVersion? version;
  try {
    version = AppVersion.parse(versionName);
  } on FormatException {
    version = null;
  }
  if (version != null && code != null && code != version.releaseBuildCode) {
    return InstalledEdition.preview;
  }
  if (RegExp(r'-\d+$').hasMatch(versionName.trim())) {
    return InstalledEdition.preview;
  }
  return InstalledEdition.stable;
}

/// Check channel selected before the user touches the segmented button.
UpdateChannel channelForInstalledEdition(InstalledEdition edition) =>
    switch (edition) {
      InstalledEdition.preview => UpdateChannel.preview,
      InstalledEdition.stable => UpdateChannel.stable,
    };

enum AppInstallFlavor { prod, dev, sandbox }

AppInstallFlavor flavorFromPackageName(String packageName) {
  if (packageName.endsWith('.dev')) return AppInstallFlavor.dev;
  if (packageName.endsWith('.test')) return AppInstallFlavor.sandbox;
  return AppInstallFlavor.prod;
}

class UpdateRelease {
  const UpdateRelease({
    required this.version,
    required this.name,
    required this.notes,
    required this.assets,
    required this.buildCode,
    required this.isPrerelease,
    this.htmlUrl,
  });
  static UpdateRelease? tryParse(Map<String, dynamic> json) {
    try {
      return UpdateRelease.fromJson(json);
    } on FormatException {
      return null;
    }
  }

  factory UpdateRelease.fromJson(Map<String, dynamic> json) {
    final tag = json['tag_name'] as String? ?? '';
    final version = AppVersion.parse(tag);
    final encodedCode = RegExp(r'-(\d+)$').firstMatch(tag)?.group(1);
    return UpdateRelease(
      version: version,
      name: json['name'] as String? ?? tag,
      notes: json['body'] as String? ?? '',
      assets: [
        for (final value in json['assets'] as List<dynamic>? ?? const [])
          UpdateAsset.fromJson(value as Map<String, dynamic>),
      ],
      buildCode: int.tryParse(encodedCode ?? '') ?? version.releaseBuildCode,
      isPrerelease: json['prerelease'] == true,
      htmlUrl: json['html_url'] as String?,
    );
  }
  final AppVersion version;
  final String name;
  final String notes;
  final List<UpdateAsset> assets;
  final int buildCode;
  final bool isPrerelease;
  final String? htmlUrl;
  UpdateAsset? pickApk(List<String> abis) {
    final apkAssets = assets.where(
      (e) => e.name.toLowerCase().endsWith('.apk'),
    );
    for (final abi in abis) {
      for (final asset in apkAssets) {
        if (asset.name.contains('-$abi.apk')) return asset;
      }
      if (abi == 'arm64-v8a' || abi == 'armeabi-v7a') {
        for (final asset in apkAssets) {
          if (asset.name.endsWith('-arm.apk')) return asset;
        }
      }
    }
    return null;
  }
}

class UpdateAsset {
  const UpdateAsset({
    required this.name,
    required this.url,
    required this.sha256,
    this.apiUrl,
  });
  factory UpdateAsset.fromJson(Map<String, dynamic> json) {
    final digest = json['digest'] as String?;
    final api = json['url'] as String?;
    return UpdateAsset(
      name: json['name'] as String? ?? '',
      url: json['browser_download_url'] as String? ?? '',
      sha256: digest?.startsWith('sha256:') == true
          ? digest!.substring(7)
          : null,
      // The release document carries the asset API URL as well. It resolves to
      // the same file via a 302 to the signed blob host, but through
      // api.github.com instead of github.com — the host that mobile networks
      // most often fail to resolve.
      apiUrl: api != null && api.startsWith('https://api.github.com/')
          ? api
          : null,
    );
  }
  final String name;
  final String url;
  final String? sha256;

  /// `https://api.github.com/repos/…/releases/assets/<id>` when available.
  final String? apiUrl;
}

class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.major, this.minor, this.patch);
  factory AppVersion.parse(String value) {
    final match = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)').firstMatch(value.trim());
    if (match == null) throw FormatException('Invalid version: $value');
    return AppVersion(
      int.parse(match.group(1)!),
      int.parse(match.group(2)!),
      int.parse(match.group(3)!),
    );
  }
  final int major;
  final int minor;
  final int patch;
  int get releaseBuildCode =>
      major * 100000000 + minor * 1000000 + patch * 10000;
  @override
  int compareTo(AppVersion other) {
    final majorResult = major.compareTo(other.major);
    if (majorResult != 0) return majorResult;
    final minorResult = minor.compareTo(other.minor);
    return minorResult != 0 ? minorResult : patch.compareTo(other.patch);
  }

  @override
  String toString() => '$major.$minor.$patch';
}

/// Which GitHub release channel to check. Maps 1:1 to GitHub's `/releases`
/// `type=` parameter so the server does the filtering.
enum UpdateChannel {
  /// Non-prerelease, non-draft. Matches workflow tag `vX.Y.Z`.
  stable,
  /// Prereleases only. Matches workflow tag `vX.Y.Z-<versionCode>`.
  preview,
}

enum UpdateInstallResult {
  started,
  permissionRequired,
  unsupported,
  failed;

  static UpdateInstallResult fromWire(String? value) => switch (value) {
    'started' => started,
    'permission_required' => permissionRequired,
    'unsupported' => unsupported,
    _ => failed,
  };
}

class _InstallInfo {
  const _InstallInfo({required this.packageName, required this.abis});
  final String packageName;
  final List<String> abis;
}
