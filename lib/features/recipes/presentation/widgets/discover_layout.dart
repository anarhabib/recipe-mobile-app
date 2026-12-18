import 'dart:math' as math;

/// Sizes and positions on Discover, from `design/screens/Home.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class DiscoverLayout {
  // Each block rises this far as it fades in.
  static const riseDistance = 24.0;

  // Search.
  static const searchHeight = 52.0;
  static const searchIcon = 18.0;

  // Kitchen selector.
  static const selectorSide = 14.0;
  static const kitchenIcon = 56.0;
  static const kitchenPlate = 38.0;
  static const kitchenRingWidth = 3.0;

  // Tonight's card stack: the olive card, the light card behind it, and the
  // buttons that hang below.
  static const stackHeight = 268.0;
  static const cardHeight = 228.0;
  static const cardPadding = 22.0;
  static const backCardLeft = 14.0;
  static const backCardRight = -6.0;
  static const backCardTop = 36.0;
  static const double backCardAngle = 5 * math.pi / 180;

  static const plateSize = 200.0;
  static const plateRight = -58.0;
  static const plateTop = 44.0;

  /// Room the title leaves for the plate on the card's right.
  static const titleRight = 150.0;
  static const titleBottom = 20.0;

  /// Small gaps between the lines of text on the card.
  static const macroGap = 2.0;
  static const metaGap = 4.0;

  /// The heart button: 46 px drawn inside a 48 px tap area, 16 px from the
  /// card's corner.
  static const likeInset = 15.0;
  static const likeVisual = 46.0;
  static const likeIcon = 20.0;
  static const burstDot = 6.0;
  static const burstDistance = 30.0;
  static const burstDots = 6;
  static const likePopScale = 1.4;

  static const cookArrow = 16.0;
  static const plusIcon = 18.0;

  // Card swap (7) and tilt (8).
  static const swapShift = 60.0;
  static const double swapAngle = 4 * math.pi / 180;
  static const double tiltMaxY = 7 * math.pi / 180;
  static const double tiltMaxX = 5 * math.pi / 180;

  /// How strong the 3D perspective is: about 900 px away, as in the HTML.
  static const perspective = 0.001;

  // Loading and error: where their content starts below the search, and
  // the gap between the kitchen and card shapes.
  static const stateTop = 56.0;
  static const loadingGap = 60.0;

  // Today's kcal card.
  static const todayRing = 44.0;
  static const todayRingStroke = 6.0;
  static const todayBarWidth = 72.0;
  static const todayBarHeight = 6.0;
}
