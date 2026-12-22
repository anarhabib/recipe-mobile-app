import 'package:flutter/painting.dart';

/// Every text style, from `docs/DESIGN.md` §2.
///
/// The styles have no color: text takes it from the theme. Each one sets its
/// own `height` and `letterSpacing`, because a value left out is inherited
/// from the surrounding text.
abstract final class AppTypography {
  static const displayFont = 'Onest';
  static const bodyFont = 'Inter';

  static const hero = TextStyle(
    fontFamily: displayFont,
    fontSize: 44,
    height: 1.02,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.8,
  );

  /// The white Welcome headline. Its last line is [welcomeHeadlineBold].
  static const welcomeHeadline = TextStyle(
    fontFamily: displayFont,
    fontSize: 40,
    height: 1.08,
    fontWeight: FontWeight.w600,
    letterSpacing: -1.4,
  );

  static const welcomeHeadlineBold = TextStyle(
    fontFamily: displayFont,
    fontSize: 40,
    height: 1.08,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.4,
  );

  static const h1 = TextStyle(
    fontFamily: displayFont,
    fontSize: 30,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
  );

  /// The light first line of Discover's headline (v3).
  static const headlineLight = TextStyle(
    fontFamily: displayFont,
    fontSize: 32,
    height: 1.12,
    fontWeight: FontWeight.w400,
    letterSpacing: -1,
  );

  /// The bold second line of Discover's headline (v3).
  static const headlineBold = TextStyle(
    fontFamily: displayFont,
    fontSize: 32,
    height: 1.12,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
  );

  /// The greeting above Discover's headline, in the same two weights.
  static const greetingLight = TextStyle(
    fontFamily: displayFont,
    fontSize: 20,
    height: 1.25,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.4,
  );

  /// The user's name in the greeting.
  static const greetingBold = TextStyle(
    fontFamily: displayFont,
    fontSize: 20,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  /// The white dish name on a photo card (v3).
  static const photoCardTitle = TextStyle(
    fontFamily: displayFont,
    fontSize: 25,
    height: 1.08,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.6,
  );

  /// The step title on How to make.
  static const stepTitle = TextStyle(
    fontFamily: displayFont,
    fontSize: 32,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -1,
  );

  static const cardTitle = TextStyle(
    fontFamily: displayFont,
    fontSize: 26,
    height: 1.05,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static const h2 = TextStyle(
    fontFamily: displayFont,
    fontSize: 18,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const timer = TextStyle(
    fontFamily: displayFont,
    fontSize: 58,
    height: 1,
    fontWeight: FontWeight.w800,
    letterSpacing: -2,
    // Every digit gets the same width, so the timer doesn't wobble.
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// The day's calories inside the Diary's rings.
  static const ringNumber = TextStyle(
    fontFamily: displayFont,
    fontSize: 26,
    height: 1.23,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
    // The rolling digits must not change the number's width.
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// The "nush." wordmark on the small logo badge.
  static const logoBadge = TextStyle(
    fontFamily: displayFont,
    fontSize: 15,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  /// The wordmark on the opening: [logoBadge] three times as big, so it
  /// shrinks into the badge without a jump.
  static const logoOpening = TextStyle(
    fontFamily: displayFont,
    fontSize: 45,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
  );

  /// Small display titles, such as the dish name on a Welcome tag.
  static const titleSmall = TextStyle(
    fontFamily: displayFont,
    fontSize: 16,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  /// "Plus" on the mark of Nush Plus.
  static const plusMark = TextStyle(
    fontFamily: displayFont,
    fontSize: 12,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const body = TextStyle(
    fontFamily: bodyFont,
    fontSize: 15,
    height: 1.5,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  /// Amounts next to the Diary's rings, and the days of its week.
  static const amount = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const label = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    height: 1.25,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  static const labelStrong = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    height: 1.25,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// Text on big buttons, such as Start cooking.
  static const button = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    height: 1.25,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// Short bold text in tags and chips.
  static const captionStrong = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    height: 1.25,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const caption = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    height: 1.25,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const captionSmall = TextStyle(
    fontFamily: bodyFont,
    fontSize: 12,
    height: 1.25,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Labels under small round buttons, such as the kitchens on Discover.
  static const captionSmallStrong = TextStyle(
    fontFamily: bodyFont,
    fontSize: 12,
    height: 1.25,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// The number on a badge, such as on the basket icon.
  static const badge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  /// The smallest text. Only for short labels next to bigger text.
  static const micro = TextStyle(
    fontFamily: bodyFont,
    fontSize: 11,
    height: 1.25,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );
}
