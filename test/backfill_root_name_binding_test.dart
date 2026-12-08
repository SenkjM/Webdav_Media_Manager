import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/models/music_library_backfill_root.dart';
import 'package:webdav_media_manager/services/library_backfill.dart';

void main() {
  test('backfill roots round-trip by source name with a normalized path', () {
    final root = MusicLibraryBackfillRoot.fromJson({
      'sourceName': ' NAS ',
      'path': 'Music/',
    });
    expect(root.sourceName, 'NAS');
    expect(root.path, '/Music');
    expect(root.toJson(), {'sourceName': 'NAS', 'path': '/Music'});
    expect(MusicLibraryBackfillRoot.fromJson(root.toJson()), root);
  });

  test('a root without a source name is unbound', () {
    final legacy = MusicLibraryBackfillRoot.fromJson({
      'accountId': '6f1c2d3e-uuid',
      'path': '/Music',
    });
    expect(legacy.sourceName, isEmpty);
  });

  test('roots match tracks by source name, not by device-local id', () {
    const roots = [MusicLibraryBackfillRoot(sourceName: 'NAS', path: '/Music')];
    expect(
      remotePathMatchesBoundRoot(
        sourceName: 'NAS',
        remotePath: '/Music/a/b.flac',
        roots: roots,
      ),
      isTrue,
    );
    expect(
      remotePathMatchesBoundRoot(
        sourceName: 'NAS',
        remotePath: '/Musicals/b.flac',
        roots: roots,
      ),
      isFalse,
    );
    expect(
      remotePathMatchesBoundRoot(
        sourceName: 'Other',
        remotePath: '/Music/b.flac',
        roots: roots,
      ),
      isFalse,
    );
  });
}
