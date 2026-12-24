import 'package:nush/core/theme/app_spacing.dart';

/// Sizes of the swipe deck on Discover (animations 39 and 40). It has no
/// HTML design; the rules are in `docs/DESIGN.md` §5.
abstract final class SwipeLayout {
  static const cardHeight = 330.0;

  /// The shortest card on a phone: on a small one the card gives way, so the
  /// section button stays in sight.
  static const phoneCardMin = 240.0;

  /// The tallest card on a phone, where the page has room to spare.
  static const phoneCardMax = 400.0;

  /// On a wide screen the cards are as tall as the page allows, between
  /// these two. The rest of Discover, above and below them, needs
  /// [aroundCard].
  static const wideCardMin = 260.0;
  static const wideCardMax = 560.0;
  static const aroundCard = 312.0;

  /// [pageHeight] is the screen without the status bar and the tab bar.
  static double wideCardHeight(double pageHeight) {
    return (pageHeight - aroundCard).clamp(wideCardMin, wideCardMax);
  }

  /// On a smaller phone than [phoneCardMin] allows, the page scrolls.
  static double phoneCardHeight(double pageHeight) {
    return (pageHeight - aroundCard).clamp(phoneCardMin, phoneCardMax);
  }

  /// The deck with its peeking cards and the buttons.
  static double deckHeight(double cardHeight) {
    return cardHeight +
        depthDrop * (shownCards - 1) +
        AppSpacing.gap16 +
        button;
  }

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
  static const nudge = 28.0;

  // The stamp on the dragged card.
  static const stampIcon = 26.0;
  static const stampScaleFrom = 0.7;

  // The buttons under the deck.
  static const button = 56.0;
  static const buttonIcon = 26.0;
  static const hintArrow = 18.0;

  /// The heart grows this much for a moment after a like (9).
  static const likeScale = 1.15;
}
