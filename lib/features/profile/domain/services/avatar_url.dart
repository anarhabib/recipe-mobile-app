import 'package:mise/core/env/env.dart';

/// The address of a user's photo.
abstract final class AvatarUrl {
  /// Wide enough for the avatar on every phone, and still a small file.
  static const _pixels = 288;

  /// The bucket on our server with the photos users picked.
  static const bucket = 'avatars';

  /// The photo saved as [file] in the folder of the user with [userId].
  static String of(String userId, String file) {
    return '${Env.supabaseUrl}/storage/v1/object/public/$bucket/$userId/$file';
  }

  /// Google gives an address that ends in the size, such as `=s96-c`: too
  /// blurry for us, so the photo is asked for in our size. Null for an
  /// address that isn't safe to open.
  static String? sharp(String url) {
    if (Uri.tryParse(url)?.scheme != 'https') return null;

    return url.replaceFirst(RegExp(r'=s\d+-c$'), '=s$_pixels-c');
  }
}
