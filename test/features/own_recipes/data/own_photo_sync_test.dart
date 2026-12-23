import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/photos/own_photo_files.dart';
import 'package:mise/core/photos/own_photo_remote.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/own_recipes/data/own_photo_sync.dart';

class _FakeRemote implements OwnPhotoRemote {
  final Map<String, Uint8List> saved = {};
  int uploads = 0;
  bool isOffline = false;

  @override
  Future<void> upload(String userId, String name, Uint8List bytes) async {
    if (isOffline) throw const FormatException('offline');

    uploads++;
    saved['$userId/$name'] = bytes;
  }

  @override
  Future<void> remove(String userId, List<String> names) async {
    if (isOffline) throw const FormatException('offline');

    for (final name in names) {
      saved.remove('$userId/$name');
    }
  }

  @override
  Future<void> removeAll(String userId) async => saved.clear();
}

void main() {
  final bytes = Uint8List.fromList([1, 2, 3]);
  late MemoryLocalStore store;
  late OwnPhotoFiles files;
  late _FakeRemote remote;
  late OwnPhotoSync sync;

  setUp(() async {
    store = MemoryLocalStore({
      StoreKey.syncedOwnRecipes: jsonEncode({
        'user': 'anna',
        'rows': [
          {'id': 'k', 'photo': 'k.jpg'},
          {'id': 'other-phone', 'photo': 'other.jpg'},
          {'id': 'none', 'photo': null},
        ],
      }),
    });
    files = OwnPhotoFiles(null);
    remote = _FakeRemote();
    sync = OwnPhotoSync(store: store, files: files, remote: () => remote);
    await files.save('k.jpg', bytes);
  });

  test("the account's photos on this phone are uploaded once", () async {
    await sync.send('anna');
    await sync.send('anna');

    expect(remote.saved, {'anna/k.jpg': bytes});
    expect(remote.uploads, 1);
  });

  test('photos of the user before are not sent', () async {
    await sync.send('ben');

    expect(remote.saved, isEmpty);
  });

  test('a dropped photo leaves the account too', () async {
    await sync.send('anna');
    await sync.drop('k.jpg');
    expect(await files.read('k.jpg'), isNull);

    await sync.send('anna');
    expect(remote.saved, isEmpty);
    expect(store.read(StoreKey.droppedOwnPhotos), '[]');
  });

  test('without internet the next try goes on', () async {
    remote.isOffline = true;
    await expectLater(sync.send('anna'), throwsException);
    remote.isOffline = false;
    await sync.send('anna');

    expect(remote.saved, {'anna/k.jpg': bytes});
  });
}
