import 'dart:ui';

/// Frosted glass values, from `docs/DESIGN.md` §1b.
///
/// Fill amounts are opacities from 0 to 1, used with a color from the theme:
/// `colors.surface.withValues(alpha: AppGlass.lightFill)`.
abstract final class AppGlass {
  /// How much the background behind plain glass is blurred.
  static const double blur = 20;

  /// Tinted glass buttons blur a little less.
  static const double tintedBlur = 16;

  /// Plain glass: cards, chips and light buttons.
  static const double lightFill = 0.55;

  /// Light glass cards on the mesh gradient (v3). The design says 46–50%;
  /// 60% keeps muted text at 4.5:1 over the strongest glow.
  static const double meshCardFill = 0.6;

  /// The light glass bar behind the tab circles (§1c v3.1).
  static const double barFill = 0.22;

  /// The open search field.
  static const double fieldFill = 0.92;

  /// The tab circles, the closed Search circle (§1c v3.1) and the round
  /// buttons over a recipe's photo: dark glass.
  /// The design says 34%; 52% keeps the white icons at 3:1 over the
  /// lightest background, which icons need.
  static const darkCircle = Color(0x852E2C24);

  /// Tinted glass buttons keep most of their color.
  static const double tintedFill = 0.88;

  /// Dark glass buttons on a photo, such as Welcome's Start (§0).
  static const darkButton = Color(0x731E201A);

  /// The dark glass card with the rings on the Diary (§0). The design says
  /// 72%; 80% keeps every ring at 3:1 over the lightest background.
  static const darkCard = Color(0xCC1E201A);

  /// Dark glass on How to make: a faint light fill on the dark screen.
  static const double darkFill = 0.08;

  /// Dark mode (`design/screens/DarkMode.dc.html`). The mesh glows at 16%:
  /// stronger, and muted text over the brightest glow drops under 4.5:1.
  static const double darkGlowStrength = 0.16;

  /// The edge of plain glass in dark mode.
  static const double nightBorder = 0.12;

  /// The tab circles in dark mode: light glass at 14%, or they disappear
  /// into the dark screen.
  static const nightCircle = Color(0x24FBFCF7);

  /// The Diary's ring card in dark mode: white glass at 7%, like the
  /// other cards, so it doesn't melt into the screen.
  static const nightCard = Color(0x12FFFFFF);

  /// Used instead of blur when the phone asks for high contrast.
  static const double solidFill = 0.92;

  /// The light edge and top highlight of every glass surface.
  static const edge = Color(0xFFFFFFFF);

  static const double plainBorder = 0.72;
  static const double plainHighlight = 0.9;
  static const double darkBorder = 0.14;
  static const double darkHighlight = 0.16;
  static const double tintedBorder = 0.38;
  static const double tintedHighlight = 0.5;

  /// The faint dark line along the bottom of tinted buttons.
  static const double tintedBottomLine = 0.08;

  /// Width of the edge, the highlight and the bottom line.
  static const double lineWidth = 1;
}
