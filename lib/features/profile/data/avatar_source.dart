import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:mise/core/photos/account_photo_headers.dart';
import 'package:mise/core/photos/photo_cache.dart';
import 'package:mise/features/profile/domain/services/avatar_url.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'avatar_source.g.dart';

/// Finds the photo of a user by its address.
typedef AvatarSource = ImageProvider Function(String url);

/// The internet the first time, the phone after that: the photo is kept with
/// the dish photos and within the same limit. Tests replace it.
@Riverpod(keepAlive: true)
AvatarSource avatarSource(Ref ref) {
  return (url) => CachedNetworkImageProvider(
    url,
    headers: AvatarUrl.isOurs(url) ? accountPhotoHeaders() : null,
    cacheManager: PhotoCache.manager,
  );
}
