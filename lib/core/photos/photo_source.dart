import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/env/env.dart';
import 'package:mise/core/photos/account_photo_headers.dart';
import 'package:mise/core/photos/own_photo_files.dart';
import 'package:mise/core/photos/own_photo_name.dart';
import 'package:mise/core/photos/own_photo_remote.dart';
import 'package:mise/core/photos/photo_cache.dart';
import 'package:mise/core/photos/photo_size.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'photo_source.g.dart';

const _storage = '${Env.supabaseUrl}/storage/v1/object';

/// Finds a dish photo by its file name, such as `shah-plov.jpg`.
typedef PhotoSource = ImageProvider Function(String file, PhotoSize size);

/// Where dish photos come from: our server's storage the first time, the
/// phone after that. The user's own ones are on the phone from the start.
/// Tests replace it, because they have no internet.
@Riverpod(keepAlive: true)
PhotoSource photoSource(Ref ref) {
  final ownPhotos = ref.watch(ownPhotoFilesProvider);

  return (file, size) {
    final own = OwnPhotoName.fileOf(file);
    if (own != null) return ownPhotos.imageOf(own) ?? _ownFromAccount(own);

    final friendPath = OwnPhotoName.friendPathOf(file);
    if (friendPath != null) return _fromAccount(friendPath);

    final cookedPath = OwnPhotoName.cookedPathOf(file);
    if (cookedPath != null) {
      return _fromAccount(
        cookedPath,
        bucket: SupabaseOwnPhotoRemote.cookedPhotos,
      );
    }

    return CachedNetworkImageProvider(
      '$_storage/public/catalog-photos/${size.name}/$file',
      cacheManager: PhotoCache.manager,
    );
  };
}

/// A photo the user took on another phone.
ImageProvider _ownFromAccount(String file) {
  final userId = Supabase.instance.client.auth.currentSession?.user.id;

  return _fromAccount('$userId/$file');
}

/// A photo in a private bucket. Only its author and their followers can
/// open it, so the request says who asks.
ImageProvider _fromAccount(
  String path, {
  String bucket = SupabaseOwnPhotoRemote.recipePhotos,
}) {
  return CachedNetworkImageProvider(
    '$_storage/authenticated/$bucket/$path',
    headers: accountPhotoHeaders(),
    cacheManager: PhotoCache.manager,
  );
}
