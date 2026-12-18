import 'dart:ui';

/// The soft mesh gradient behind every light screen (`docs/DESIGN.md` §0):
/// three large glows that fade out on a calm off-white.
abstract final class AppMesh {
  static const base = Color(0xFFF4F5F1);

  static const saffron = Color(0xFFF3BE5E);
  static const sage = Color(0xFFBFD06A);
  static const peach = Color(0xFFF09A7C);

  /// Where each glow is fully transparent, as a share of its radius.
  static const double fade = 0.72;
  static const double sageFade = 0.74;
}
