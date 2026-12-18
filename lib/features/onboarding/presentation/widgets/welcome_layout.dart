import 'dart:ui';

/// Sizes and positions of the Welcome picture, from
/// `design/screens/Main.dc.html`.
///
/// They place the pieces of one illustration, so they are not part of the
/// shared spacing scale in `AppSpacing`.
abstract final class WelcomeLayout {
  /// The plate and its three tags are drawn in a box of the design's size,
  /// then scaled down on phones that have less room.
  static const heroSize = Size(390, 310);
  static const plateSize = 300.0;
  static const plateLeft = 62.0;

  static const proteinTagLeft = 18.0;
  static const proteinTagTop = 82.0;
  static const kcalTagRight = 16.0;
  static const kcalTagTop = 22.0;
  static const dishTagRight = 22.0;
  static const dishTagTop = 252.0;

  /// Where each tag starts its bob, as a share of the loop, so the three
  /// don't move together.
  static const tagBobPhases = [0.0, 0.34, 0.46];
  static const tagBobHeight = 12.0;
  static const tagDotSize = 10.0;

  /// The dark calorie tag is ink glass at this opacity.
  static const darkTagFill = 0.78;

  /// The big light-olive circle behind the plate. Its center is this far
  /// right of the screen's middle.
  static const bigBlobSize = 420.0;
  static const bigBlobShift = 55.0;
  static const bigBlobTop = 60.0;

  /// The saffron circle that peeks in from the left edge.
  static const smallBlobSize = 120.0;
  static const smallBlobLeft = -44.0;
  static const smallBlobTop = 300.0;
  static const smallBlobOpacity = 0.9;

  /// The photo lands from this size. It no longer turns (DESIGN.md §1d).
  static const plateDropScale = 0.6;

  /// The light ring around the Welcome photo is wider than elsewhere.
  static const photoRing = 8.0;

  /// Each headline line rises this far out of this much blur.
  static const revealRise = 28.0;
  static const revealBlur = 8.0;

  /// The pill with a fork and knife inside the headline.
  static const headlinePill = Size(62, 40);
  static const headlineIcon = 22.0;
  static const bodyMaxWidth = 310.0;

  static const knobSize = 52.0;
  static const knobIcon = 22.0;
  static const pulseSpread = 18.0;
  static const pulseStartOpacity = 0.45;
  static const chevronDimOpacity = 0.25;

  static const stepDotSize = 6.0;
  static const stepDotActiveWidth = 22.0;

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
