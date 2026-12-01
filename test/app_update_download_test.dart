import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/services/app_update_service.dart';

/// Serve [body] on loopback. Returns the server plus the number of requests.
Future<HttpServer> _serve(List<int> body) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((request) async {
    final response = request.response;
    response.statusCode = HttpStatus.ok;
    response.headers.contentLength = body.length;
    response.add(body);
    await response.close();
  });
  return server;
}

void main() {
  test('download retries a transient 503 and writes the whole file', () async {
    final body = Uint8List.fromList(List<int>.generate(2 * 1024 * 1024, (i) => i & 0xff));
    var requests = 0;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      requests++;
      final response = request.response;
      if (requests < 3) {
        response.statusCode = HttpStatus.serviceUnavailable;
        await response.close();
        return;
      }
      response.statusCode = HttpStatus.ok;
      response.headers.contentLength = body.length;
      response.add(body);
      await response.close();
    });

    final temp = await Directory.systemTemp.createTemp('update-download-test');
    try {
      final url = 'http://127.0.0.1:${server.port}/probe.bin';
      final file = await AppUpdateService().download(
        UpdateAsset(name: 'probe.bin', url: url, sha256: null),
        targetDirectory: temp,
      );
      expect(await file.length(), body.length);
      expect(requests, greaterThanOrEqualTo(3));
      await file.delete();
    } finally {
      await server.close(force: true);
      await temp.delete(recursive: true);
    }
  });

  test('download reports a typed error when the server keeps failing', () async {
    var requests = 0;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      requests++;
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
    });
    final temp = await Directory.systemTemp.createTemp('update-download-test');
    try {
      final url = 'http://127.0.0.1:${server.port}/missing.bin';
      await expectLater(
        AppUpdateService().download(
          UpdateAsset(name: 'missing.bin', url: url, sha256: null),
          targetDirectory: temp,
        ),
        throwsA(isA<UpdateDownloadError>()),
      );
      expect(requests, greaterThanOrEqualTo(1));
    } finally {
      await server.close(force: true);
      await temp.delete(recursive: true);
    }
  });

  test('download rejects a file that does not match the digest', () async {
    final body = Uint8List.fromList(List<int>.filled(1024, 7));
    final server = await _serve(body);
    final temp = await Directory.systemTemp.createTemp('update-download-test');
    try {
      final url = 'http://127.0.0.1:${server.port}/bad-hash.bin';
      await expectLater(
        AppUpdateService().download(
          UpdateAsset(
            name: 'bad-hash.bin',
            url: url,
            sha256: 'deadbeef' * 8,
          ),
          targetDirectory: temp,
        ),
        throwsA(isA<UpdateDownloadError>()),
      );
    } finally {
      await server.close(force: true);
      await temp.delete(recursive: true);
    }
  });
}
