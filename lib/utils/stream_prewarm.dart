import 'dart:async';
import 'dart:io';

import '../models/video_settings.dart';
import '../models/webdav_stream.dart';
import '../services/rust_core_service.dart';

/// How long the caller may wait for the metadata warm-up before playback
/// proceeds anyway.
///
/// MustProxy drivers resolve the signed link and the encrypted container
/// header on their first ranged read; both are cached per account/path
/// afterwards. Doing that while libmpv boots removes that cold chain from the
/// first frame, but a slow network must never delay playback indefinitely.
const Duration streamPrewarmBudget = Duration(milliseconds: 900);

/// Bytes read from the start of the stream while warming.
const int prewarmHeadBytes = 512 * 1024;

/// Bytes read from the end of the stream while warming (MP4 moov lives there).
const int prewarmTailBytes = 256 * 1024;

/// Best-effort warm-up for a proxied stream.
///
/// Only the local Rust proxy is warmed: a direct upstream URL costs exactly the
/// same single request libmpv is about to make, so prewarming it would only add
/// traffic. Failures and timeouts are swallowed on purpose — a warm-up must
/// never fail a playback attempt.
///
/// The head read is awaited (bounded by [budget]) because the signed link and
/// the container header are exactly what the first real request would pay for;
/// the tail read runs in the background and only helps demuxers that seek to
/// the end before they start reading.
Future<void> prewarmStream(
  WebDavStreamSource source, {
  Duration budget = streamPrewarmBudget,
}) async {
  if (!source.viaProxy || source.uri.isEmpty) return;
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
  Future<void>? tail;
  try {
    await _warmRange(client, source.uri, 0, prewarmHeadBytes - 1).timeout(budget);
    if (source.size > prewarmHeadBytes * 2) {
      tail = _warmRange(
        client,
        source.uri,
        source.size - prewarmTailBytes,
        source.size - 1,
      ).timeout(budget).catchError((Object _) {});
      unawaited(tail);
    }
  } catch (_) {
    // Best effort only: slow or failed warm-ups are not playback errors.
  } finally {
    if (tail != null) {
      unawaited(tail.whenComplete(() => client.close(force: true)));
    } else {
      client.close(force: true);
    }
  }
}

Future<void> _warmRange(
  HttpClient client,
  String uri,
  int start,
  int end,
) async {
  final request = await client.getUrl(Uri.parse(uri));
  request.headers.set(HttpHeaders.rangeHeader, 'bytes=$start-$end');
  final response = await request.close();
  await response.drain<void>();
}

/// How long a seek-target warm-up may run before it is abandoned.
const Duration seekPrewarmBudget = Duration(seconds: 8);

/// Warm the byte range around a seek target while libmpv seeks there.
///
/// A seek clears libmpv's forward demuxer cache and refills it over the proxy;
/// reading the target range from Dart in parallel primes the signed link and
/// keeps the transport pipeline busy, which shortens the post-seek stall.
///
/// The window is [prewarmSeconds] of playback (see
/// [SeekPrewarmSettings.bytesFor]) starting at the target byte offset. It is
/// skipped when [prewarmSeconds] is 0, when the target is already buffered by
/// at least [SeekPrewarmSettings.skipAheadBytes], or when [isCurrent] reports a
/// newer seek has superseded this one. Failures are swallowed: a warm-up must
/// never fail a playback attempt.
Future<void> prewarmSeekTarget(
  WebDavStreamSource source, {
  required Duration target,
  required Duration? duration,
  required int prewarmSeconds,
  Duration? bufferedAhead,
  bool Function()? isCurrent,
  Duration budget = seekPrewarmBudget,
}) async {
  if (!source.viaProxy || source.uri.isEmpty || prewarmSeconds <= 0) return;
  final totalSize = source.size;
  if (totalSize <= 0) return;
  final durationMs = duration?.inMilliseconds ?? 0;

  if (bufferedAhead != null &&
      bufferedAhead > Duration.zero &&
      durationMs > 0) {
    final bytesPerSecond = totalSize / (durationMs / 1000.0);
    final aheadBytes = bufferedAhead.inMilliseconds / 1000.0 * bytesPerSecond;
    if (aheadBytes >= SeekPrewarmSettings.skipAheadBytes) return;
  }

  final bytes = SeekPrewarmSettings.bytesFor(
    size: totalSize,
    duration: duration,
    seconds: prewarmSeconds,
  );
  if (bytes <= 0) return;

  final offset = durationMs > 0
      ? (totalSize * (target.inMilliseconds / durationMs)).round()
      : 0;
  final start = offset.clamp(0, totalSize - 1);
  final end = (start + bytes - 1).clamp(start, totalSize - 1);

  // Prefer the Rust cache: prefetching blocks there is exactly what the proxy
  // stream will look up when libmpv reads the same range, so the bytes survive
  // the seek instead of being thrown away.
  final accountId = source.accountId;
  final remotePath = source.remotePath;
  if (accountId.isNotEmpty && remotePath.isNotEmpty) {
    try {
      if (isCurrent != null && !isCurrent()) return;
      final reply = await RustCoreService.runOffMain(
        () => RustCoreService.proxyPrefetch(
          accountId: accountId,
          remotePath: remotePath,
          size: totalSize,
          start: start,
          end: end,
        ),
      ).timeout(budget);
      if (reply != null && !reply.startsWith('error:')) return;
    } catch (_) {
      // Fall through to the HTTP warm-up below.
    }
  }

  final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
  try {
    if (isCurrent != null && !isCurrent()) return;
    await _warmRange(client, source.uri, start, end).timeout(budget);
  } catch (_) {
    // Best effort only.
  } finally {
    client.close(force: true);
  }
}
