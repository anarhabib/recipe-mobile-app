import 'dart:typed_data';

/// How a finished story picture (a 1080 × 1920 PNG) leaves the app.
abstract interface class StorySharer {
  /// Opens Instagram's story editor with [picture] as the background and
  /// [sticker] on it, which the user can move there.
  /// Gives false when Instagram isn't installed or can't take it.
  Future<bool> toInstagram(Uint8List picture, {Uint8List? sticker});

  /// Opens the phone's own share sheet with the picture, for any other app.
  /// Gives false when the sheet couldn't open.
  Future<bool> toOtherApp(Uint8List picture);

  /// Saves the picture in the phone's photos. Gives false when it couldn't.
  Future<bool> save(Uint8List picture);
}
