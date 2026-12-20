/// The sizes every dish photo has on the server. `tool/make_photos.dart`
/// makes them, and each one's name is its folder there.
enum PhotoSize {
  /// 720 px on the long side: cards and everything smaller.
  card,

  /// 960 px on the long side: photos as wide as the screen.
  full,
}
