/// Sizes on Welcome, from `docs/DESIGN.md` §5.
///
/// They place the pieces of one screen, so they are not part of the shared
/// spacing scale in `AppSpacing`.
abstract final class WelcomeLayout {
  /// The two dark shades over the photos: (opacity, pixels from the top)
  /// behind the headline, and (opacity, pixels from the bottom) behind the
  /// features and the button. In pixels, not shares of the height, so the
  /// text is always on the dark part: white stays at 4.5:1 over the white
  /// plates.
  static const shadeTop = [(0.62, 0.0), (0.55, 220.0), (0.0, 360.0)];
  static const shadeBottom = [(0.9, 0.0), (0.72, 330.0), (0.0, 470.0)];

  /// The dark glass circle behind a feature's icon.
  static const featureCircle = 40.0;
  static const featureIcon = 20.0;

  /// The page dots: the open page's dot is longer.
  static const dot = 8.0;
  static const dotOpen = 24.0;
  static const dotOpacity = 0.45;
}
