import 'dart:convert';

import 'package:mise/core/photos/own_photo_files.dart';
import 'package:mise/core/photos/own_photo_remote.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/synced_copy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_photo_sync.g.dart';

/// Keeps the photos of own recipes in the account like the ones on the
/// phone. `AccountSync` calls [send] after the recipes themselves.
class OwnPhotoSync {
  const new({
    required this._store,
    required this._files,
    required this._remote,
  });

  final LocalStore _store;
  final OwnPhotoFiles _files;

  /// Asked for only when something is sent: without an account there is
  /// nothing to talk to.
  final OwnPhotoRemote Function() _remote;

  /// Deletes the photo [name] here, and in the account with the next [send].
  Future<void> drop(String name) async {
    final dropped = {..._read(StoreKey.droppedOwnPhotos), name};
    await _write(StoreKey.droppedOwnPhotos, dropped);
    await _files.delete(name);
  }

  /// Uploads the photos of the recipes that [userId]'s account has, and
  /// removes the dropped ones. Throws an [Exception] when the server can't
  /// be reached, and then the next call goes on.
  Future<void> send(String userId) async {
    final sent = {..._read(StoreKey.sentOwnPhotos)};
    for (final name in _photosInAccount(userId)) {
      if (sent.contains(name)) continue;

      // Null for a photo from another phone, which is there already.
      final bytes = await _files.read(name);
      if (bytes != null) await _remote().upload(userId, name, bytes);
      await _write(StoreKey.sentOwnPhotos, sent..add(name));
    }

    final dropped = _read(StoreKey.droppedOwnPhotos);
    if (dropped.isEmpty) return;

    await _remote().remove(userId, dropped.toList());
    // More may have been dropped meanwhile.
    final left = _read(StoreKey.droppedOwnPhotos).difference(dropped);
    await _write(StoreKey.droppedOwnPhotos, left);
    await _write(StoreKey.sentOwnPhotos, sent.difference(dropped));
  }

  /// Only recipes the account has: the phone may still hold those of the
  /// user before.
  Iterable<String> _photosInAccount(String userId) {
    final copy = SyncedCopy.read(_store, StoreKey.syncedOwnRecipes);
    if (copy.userId != userId) return const [];

    return copy.rows.map((row) => row['photo']).whereType<String>();
  }

  Set<String> _read(StoreKey key) {
    final text = _store.read(key);
    if (text == null || text.isEmpty) return const {};

    try {
      final names = jsonDecode(text);

      return names is List<Object?> ? names.whereType<String>().toSet() : {};
    } on FormatException {
      return const {};
    }
  }

  Future<void> _write(StoreKey key, Set<String> names) {
    return _store.write(key, jsonEncode([...names]));
  }
}

@Riverpod(keepAlive: true)
OwnPhotoSync ownPhotoSync(Ref ref) {
  return OwnPhotoSync(
    store: ref.watch(localStoreProvider),
    files: ref.watch(ownPhotoFilesProvider),
    remote: () => ref.read(ownPhotoRemoteProvider),
  );
}
