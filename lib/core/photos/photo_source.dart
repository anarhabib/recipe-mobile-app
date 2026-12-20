import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/env/env.dart';
import 'package:mise/core/photos/photo_cache.dart';
import 'package:mise/core/photos/photo_size.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photo_source.g.dart';

/// Finds a dish photo by its file name, such as `shah-plov.jpg`.
typedef PhotoSource = ImageProvider Function(String file, PhotoSize size);

/// Where dish photos come from: our server's storage the first time, the
/// phone after that. Tests replace it, because they have no internet.
@Riverpod(keepAlive: true)
PhotoSource photoSource(Ref ref) {
  return (file, size) => CachedNetworkImageProvider(
    '${Env.supabaseUrl}/storage/v1/object/public/catalog-photos/'
    '${size.name}/$file',
    cacheManager: PhotoCache.manager,
  );
}
