/// Gaps, paddings and fixed sizes, from `docs/DESIGN.md` §3.
abstract final class AppSpacing {
  static const double gap6 = 6;
  static const double gap8 = 8;
  static const double gap10 = 10;
  static const double gap12 = 12;
  static const double gap14 = 14;
  static const double gap16 = 16;
  static const double gap18 = 18;
  static const double gap22 = 22;

  /// Left and right padding of a screen.
  static const double screenSide = 20;

  /// Left and right padding on Welcome and How to make.
  static const double screenSideWide = 24;

  /// Space between the phone's status bar and the first content.
  static const double screenTop = 12;

  /// The smallest area a finger can tap reliably.
  static const double minTouchTarget = 44;

  /// Android's recommended tap size. Use it for small buttons when there is
  /// room.
  static const double tapTarget = 48;
  static const double iconButton = 46;

  /// Space under the floating tab bar, or more when the phone needs it.
  static const double navBottom = 28;

  static const double ctaHeight = 56;

  /// The light ring around a round dish photo. Welcome uses a wider one.
  static const double photoRing = 6;
}
