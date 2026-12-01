// SPDX-License-Identifier: AGPL-3.0-or-later
import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/models/video_settings.dart';
import 'package:webdav_media_manager/services/settings_service.dart';

void main() {
  test('seek prewarm seconds clamp to 0..60', () {
    expect(SeekPrewarmSettings.clampSeconds(-5), 0);
    expect(SeekPrewarmSettings.clampSeconds(0), 0);
    expect(SeekPrewarmSettings.clampSeconds(5), 5);
    expect(SeekPrewarmSettings.clampSeconds(60), 60);
    expect(SeekPrewarmSettings.clampSeconds(999), 60);
    expect(SettingsService.defaultSeekPrewarmSeconds, 5);
    expect(SettingsService.seekPrewarmPresets, [5, 10, 30]);
  });

  test('zero seconds disables the prefetch', () {
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 100 * 1024 * 1024,
        duration: const Duration(seconds: 100),
        seconds: 0,
      ),
      0,
    );
  });

  test('window follows the average bitrate', () {
    // 100 MiB over 100 s = 1 MiB/s, so 5 s of playback is 5 MiB.
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 100 * 1024 * 1024,
        duration: const Duration(seconds: 100),
        seconds: 5,
      ),
      5 * 1024 * 1024,
    );
    // 10 s of the same file.
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 100 * 1024 * 1024,
        duration: const Duration(seconds: 100),
        seconds: 10,
      ),
      10 * 1024 * 1024,
    );
  });

  test('unknown duration falls back to a fixed 4 MiB window', () {
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 100 * 1024 * 1024,
        duration: null,
        seconds: 5,
      ),
      SeekPrewarmSettings.fallbackBytes,
    );
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 100 * 1024 * 1024,
        duration: Duration.zero,
        seconds: 5,
      ),
      SeekPrewarmSettings.fallbackBytes,
    );
  });

  test('high and low bitrates are clamped', () {
    // 8 GiB over 600 s ≈ 13.6 MiB/s; 60 s would be ~820 MiB.
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 8 * 1024 * 1024 * 1024,
        duration: const Duration(seconds: 600),
        seconds: 60,
      ),
      SeekPrewarmSettings.maxBytes,
    );
    // 200 KiB/s at 1 s is below the 1 MiB floor.
    expect(
      SeekPrewarmSettings.bytesFor(
        size: 20 * 1024 * 1024,
        duration: const Duration(seconds: 100),
        seconds: 1,
      ),
      SeekPrewarmSettings.minBytes,
    );
  });
}
