/// Sizes of the swipe deck on Discover (animations 39 and 40). It has no
/// HTML design; the rules are in `docs/DESIGN.md` §5.
abstract final class SwipeLayout {
  static const cardHeight = 330.0;

  /// Cards on screen: the one to swipe and the next ones peeking out below.
  static const shownCards = 3;

  /// Each card further back is this much smaller and lower.
  static const depthScale = 0.06;
  static const depthDrop = 20.0;

  /// How much of the page's light color covers each card further back, so
  /// the stack reads as separate cards.
  static const depthVeil = 0.35;

  /// How far the card tilts when it is dragged by its own width, in
  /// radians: about 13 degrees.
  static const tilt = 0.23;

  /// A card flies this many of its widths to the side.
  static const flyWidths = 1.5;

  /// How far the first card nudges to each side, in pixels.
  static const nudge = 46.0;

  // The stamp on the dragged card.
  static const stampIcon = 26.0;
  static const stampScaleFrom = 0.7;

  // The buttons under the deck.
  static const button = 56.0;
  static const buttonIcon = 26.0;
  static const hintArrow = 18.0;

  // Like burst (9).
  static const burstDots = 6;
  static const burstDot = 7.0;
  static const burstDistance = 44.0;
  static const burstHeart = 1.4;
}
