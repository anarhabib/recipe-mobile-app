import 'package:mise/core/theme/app_glass.dart';

/// Sizes on My pantry, from `docs/DESIGN.md` §5. The screen has no HTML.
abstract final class PantryLayout {
  static const riseDistance = 22.0;

  /// The space around a chip's round icon: 4 px of padding and the 1 px
  /// glass line, the same on three sides.
  static const double chipInset = 4 + AppGlass.lineWidth;

  /// How strong the light olive of an ingredient at home is.
  static const atHomeFill = 0.35;

  static const searchIcon = 22.0;
  static const clearIcon = 20.0;
  static const loadingHeight = 220.0;
  static const errorTop = 56.0;
}
