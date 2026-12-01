// SPDX-License-Identifier: AGPL-3.0-or-later
import 'package:flutter_test/flutter_test.dart';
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
}
