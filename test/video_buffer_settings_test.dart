// SPDX-License-Identifier: AGPL-3.0-or-later
import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/models/proxy_cache_settings.dart';
import 'package:webdav_media_manager/models/video_settings.dart';
import 'package:webdav_media_manager/services/settings_service.dart';

void main() {
  test('video cache size clamps to the supported range', () {
    expect(VideoBufferSettings.clamp(0), VideoBufferSettings.minMb);
    expect(VideoBufferSettings.clamp(1), VideoBufferSettings.minMb);
    expect(VideoBufferSettings.clamp(64), 64);
    expect(VideoBufferSettings.clamp(4096), VideoBufferSettings.maxMb);
  });

  test('media_kit gets the cache size in bytes', () {
    expect(VideoBufferSettings.bytesFor(64), 64 * 1024 * 1024);
    expect(
      VideoBufferSettings.bytesFor(0),
      VideoBufferSettings.minMb * 1024 * 1024,
    );
  });

  test('settings exposes the same buffer bounds as the player config', () {
    expect(SettingsService.minVideoBufferMb, VideoBufferSettings.minMb);
    expect(SettingsService.maxVideoBufferMb, VideoBufferSettings.maxMb);
    expect(SettingsService.defaultVideoBufferMb, VideoBufferSettings.defaultMb);
  });

  test('read-ahead seconds clamp to 1..60', () {
    expect(VideoReadAheadSettings.clampSeconds(0), 1);
    expect(VideoReadAheadSettings.clampSeconds(1), 1);
    expect(VideoReadAheadSettings.clampSeconds(5), 5);
    expect(VideoReadAheadSettings.clampSeconds(60), 60);
    expect(VideoReadAheadSettings.clampSeconds(999), 60);
    expect(SettingsService.defaultVideoReadAheadSeconds, 5);
    expect(VideoReadAheadSettings.presets, [1, 5, 10, 30]);
    expect(VideoBufferSettings.presets, [32, 64, 128, 256]);
  });

  test('read chunk size clamps to 32 KiB..10 MiB and maps to bytes', () {
    expect(VideoLavfBufferSettings.clampKb(0), 32);
    expect(VideoLavfBufferSettings.clampKb(32), 32);
    expect(VideoLavfBufferSettings.clampKb(1024), 1024);
    expect(VideoLavfBufferSettings.clampKb(10240), 10240);
    expect(VideoLavfBufferSettings.clampKb(999999), 10240);
    expect(VideoLavfBufferSettings.bytesFor(1024), 1024 * 1024);
    expect(VideoLavfBufferSettings.defaultKb, 32);
    expect(VideoLavfBufferSettings.presets, [32, 256, 1024, 4096, 10240]);
    expect(SettingsService.defaultVideoLavfBufferKb, 32);
    expect(
      SettingsService.videoLavfBufferPresets,
      VideoLavfBufferSettings.presets,
    );
  });

  test('direct-link video proxying is off by default', () {
    final settings = SettingsService();
    expect(settings.proxyDirectLinkVideoEnabled, isFalse);
  });

  test('proxy cache budget clamps to 64..8192 MB with the documented presets', () {
    expect(ProxyCacheSettings.clampMb(0), ProxyCacheSettings.minMb);
    expect(ProxyCacheSettings.clampMb(100), 100);
    expect(ProxyCacheSettings.clampMb(99999), ProxyCacheSettings.maxMb);
    expect(ProxyCacheSettings.defaultMb, 1024);
    expect(ProxyCacheSettings.presets, [256, 512, 1024, 2048, 4096]);
    expect(SettingsService.defaultProxyCacheMb, 1024);
    expect(
      ProxyCacheSettings.bytesFor(1024),
      1024 * 1024 * 1024,
    );
  });
}
