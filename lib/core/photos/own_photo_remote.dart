import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'own_photo_remote.g.dart';

/// The user's photos of one kind in their account. Every method throws an
/// [Exception] when the server refuses or can't be reached.
abstract interface class OwnPhotoRemote {
  /// Does nothing when the photo is there already.
  Future<void> upload(String userId, String name, Uint8List bytes);

  /// Photos that aren't there are skipped.
  Future<void> remove(String userId, List<String> names);

  Future<void> removeAll(String userId);
}

/// Keeps each user's photos in a private bucket, in a folder with their id.
class SupabaseOwnPhotoRemote implements OwnPhotoRemote {
  const new(this._client, {required this._bucket});

  static const recipePhotos = 'recipe-photos';
  static const cookedPhotos = 'cooked-photos';
  static const _timeout = Duration(seconds: 60);
  static const _alreadyThere = '409';

  final SupabaseClient _client;
  final String _bucket;

  StorageFileApi get _photos => _client.storage.from(_bucket);

  @override
  Future<void> upload(String userId, String name, Uint8List bytes) async {
    try {
      await _photos
          .uploadBinary(
            '$userId/$name',
            bytes,
            fileOptions: const FileOptions(contentType: 'image/jpeg'),
          )
          .timeout(_timeout);
    } on StorageException catch (error) {
      if (error.statusCode != _alreadyThere) rethrow;
    }
  }

  @override
  Future<void> remove(String userId, List<String> names) async {
    if (names.isEmpty) return;

    await _photos
        .remove([for (final name in names) '$userId/$name'])
        .timeout(_timeout);
  }

  @override
  Future<void> removeAll(String userId) async {
    // The server lists at most 100 at a time.
    while (true) {
      final photos = await _photos.list(path: userId).timeout(_timeout);
      if (photos.isEmpty) return;

      await remove(userId, [for (final photo in photos) photo.name]);
    }
  }
}

/// The photos of the user's own recipes.
@Riverpod(keepAlive: true)
OwnPhotoRemote ownPhotoRemote(Ref ref) {
  return SupabaseOwnPhotoRemote(
    Supabase.instance.client,
    bucket: SupabaseOwnPhotoRemote.recipePhotos,
  );
}

/// The photos of dishes the user cooked from others' recipes.
@Riverpod(keepAlive: true)
OwnPhotoRemote cookedPhotoRemote(Ref ref) {
  return SupabaseOwnPhotoRemote(
    Supabase.instance.client,
    bucket: SupabaseOwnPhotoRemote.cookedPhotos,
  );
}
