import 'package:flutter_test/flutter_test.dart';
import 'package:webdav_media_manager/models/webdav_account.dart';
import 'package:webdav_media_manager/services/cloud_drive_service.dart';

void main() {
  group('relative item paths', () {
    test('root level entries stay relative to the source root', () {
      expect(
        CloudDriveService.relativeItemPath('/', '123 open', isDirectory: true),
        '/123 open/',
      );
      expect(
        CloudDriveService.relativeItemPath('/', 'a.mkv', isDirectory: false),
        '/a.mkv',
      );
    });

    test('nested entries are built from the account-relative parent', () {
      expect(
        CloudDriveService.relativeItemPath(
          '/123 open/',
          'Music',
          isDirectory: true,
        ),
        '/123 open/Music/',
      );
      expect(
        CloudDriveService.relativeItemPath(
          '123 open/Video',
          'x.mp4',
          isDirectory: false,
        ),
        '/123 open/Video/x.mp4',
      );
      expect(
        CloudDriveService.relativeItemPath(
          '//',
          'top',
          isDirectory: true,
        ),
        '/top/',
      );
    });
  });

  group('source-root join', () {
    test('a /dav source root is applied exactly once', () {
      final account = WebDavAccount(
        id: 'a',
        name: 'n',
        url: 'http://nas.lan:5244',
        username: 'guest',
        remotePath: '/dav',
      );
      final root = CloudDriveService.relativeItemPath('/', 'R', isDirectory: true);
      final sub = CloudDriveService.relativeItemPath(
        root,
        'DLsite',
        isDirectory: true,
      );
      expect(
        CloudDriveService.joinRemotePath(account, sub),
        '/dav/R/DLsite/',
      );
      expect(
        CloudDriveService.joinRemotePath(account, '/'),
        '/dav/',
      );
    });

    test('a base url that already contains /dav needs a / source root', () {
      final account = WebDavAccount(
        id: 'b',
        name: 'n',
        url: 'http://nas.lan:5244/dav',
        username: 'guest',
        remotePath: '/',
      );
      expect(
        CloudDriveService.joinRemotePath(account, '/R/DLsite'),
        '/R/DLsite',
      );
    });
  });
}



