import 'dart:ui';

import 'package:mise/core/theme/app_colors.dart';

/// The soft mesh gradient behind every light screen (`docs/DESIGN.md` §0):
/// three large glows that fade out on a calm off-white.
abstract final class AppMesh {
  static const Color base = AppColors.background;

  static const saffron = Color(0xFFF3BE5E);
  static const sage = Color(0xFFBFD06A);
  static const peach = Color(0xFFF09A7C);

  /// From the top right, over the middle left, to the bottom right.
  static const List<Color> glows = [saffron, sage, peach];

  /// Where each glow is fully transparent, as a share of its radius.
  static const double fade = 0.72;
  static const double sageFade = 0.74;
}
