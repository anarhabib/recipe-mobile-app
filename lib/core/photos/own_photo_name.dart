/// Tells the user's own photos from the app's by their name, so a recipe can
/// have either in `Recipe.image`.
abstract final class OwnPhotoName {
  static const _folder = 'my/';
  static const _friendsFolder = 'by/';
  static const _cookedFolder = 'cooked/';

  /// What a recipe has as its image for the photo saved as [file].
  static String imageOf(String file) => '$_folder$file';

  /// The same for the photo of somebody the user follows.
  static String imageBy(String authorId, String file) {
    return '$_friendsFolder$authorId/$file';
  }

  /// The same for a photo of a dish that somebody cooked.
  static String cookedImageBy(String userId, String file) {
    return '$_cookedFolder$userId/$file';
  }

  /// Where the photo behind [image] is in the bucket of cooked photos, or
  /// null for every other photo.
  static String? cookedPathOf(String image) {
    return image.startsWith(_cookedFolder)
        ? image.substring(_cookedFolder.length)
        : null;
  }

  /// Where the photo behind [image] is in the bucket of recipe photos, or
  /// null when it isn't by somebody the user follows.
  static String? friendPathOf(String image) {
    return image.startsWith(_friendsFolder)
        ? image.substring(_friendsFolder.length)
        : null;
  }

  /// The saved file behind [image], or null for one of the app's photos.
  static String? fileOf(String image) {
    return image.startsWith(_folder) ? image.substring(_folder.length) : null;
  }
}
