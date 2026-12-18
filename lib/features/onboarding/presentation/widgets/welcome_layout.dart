/// Sizes on Welcome, from `design/screens/Main.dc.html` (v3).
///
/// They place the pieces of one screen, so they are not part of the shared
/// spacing scale in `AppSpacing`.
abstract final class WelcomeLayout {
  /// The photo settles from this zoom (animation 2).
  static const photoSettle = 1.12;

  /// The dark shade over the photo: (opacity, pixels from the top) for the
  /// headline, then (opacity, pixels from the bottom) for the paragraph and
  /// the button. In pixels, not shares of the height, so the text is
  /// always on the dark part: white stays at 4.5:1 over the white plates.
  static const shadeTop = [(0.62, 0.0), (0.55, 280.0), (0.12, 400.0)];
  static const shadeBottom = [(0.72, 230.0), (0.9, 0.0)];

  /// The round dish photos inside the headline (animation 4), and their
  /// white ring.
  static const chipSize = 50.0;
  static const chipRing = 2.0;
  static const chipRingOpacity = 0.85;
  static const chipPhotos = [
    'assets/images/recipes/shah-plov.jpg',
    'assets/images/recipes/pesto-gnocchi.jpg',
  ];

  /// Each headline line rises this far out of this much blur.
  static const revealRise = 28.0;
  static const revealBlur = 8.0;

  /// The paragraph keeps clear of the right edge, as in the design.
  static const bodyMaxWidth = 286.0;
  static const bodyOpacity = 0.92;

  /// Start cooking: a 68 px dark glass track and a 56 px white knob, 6 px
  /// from every edge, so the round ends are concentric.
  static const trackHeight = 68.0;
  static const knobSize = 56.0;
  static const double knobInset = (trackHeight - knobSize) / 2;
  static const knobIcon = 22.0;
  static const pulseSpread = 16.0;
  static const pulseStartOpacity = 0.5;
  static const chevronDimOpacity = 0.25;
  static const chevronOpacity = 0.8;

  /// Pressed, the whole button shrinks a little.
  static const trackPressedScale = 0.97;

  /// How far the Start cooking knob must be dragged to count, as a share of
  /// the way.
  static const slideToStartShare = 0.7;

  /// The olive splash shrinks to this square, then fades out at this scale.
  static const splashTile = 92.0;
  static const splashEndScale = 0.4;

  /// The splash logo grows from this size and settles at the smaller one.
  static const splashLogoStartScale = 1.5;
  static const splashLogoEndScale = 0.75;
}
