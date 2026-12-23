/// Tells the user's own photos from the app's by their name, so a recipe can
/// have either in `Recipe.image`.
abstract final class OwnPhotoName {
  static const _folder = 'my/';

  /// What a recipe has as its image for the photo saved as [file].
  static String imageOf(String file) => '$_folder$file';

  /// The saved file behind [image], or null for one of the app's photos.
  static String? fileOf(String image) {
    return image.startsWith(_folder) ? image.substring(_folder.length) : null;
  }
}
