import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_typography.dart';

/// Text on the Instagram story cards (`docs/DESIGN.md` §7). A card is drawn
/// at 360 × 640 and saved three times larger, so these are card sizes.
abstract final class AppStoryTypography {
  static const logo = TextStyle(
    fontFamily: AppTypography.displayFont,
    fontSize: 17,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );

  /// "Bişirdim" in the top pill, and the date line.
  static const label = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 13,
    height: 1.3,
    fontWeight: FontWeight.w500,
  );

  /// The kitchen, above the dish.
  static const kitchen = TextStyle(
    fontFamily: AppTypography.displayFont,
    fontSize: 30,
    height: 1.02,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.8,
  );

  static const dish = TextStyle(
    fontFamily: AppTypography.displayFont,
    fontSize: 46,
    height: 1.02,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
  );

  static const statNumber = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 15,
    height: 1.1,
    fontWeight: FontWeight.w700,
  );

  /// The small card on the user's own photo.
  static const stickerLabel = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 11,
    height: 1.3,
    fontWeight: FontWeight.w500,
  );

  static const stickerDish = TextStyle(
    fontFamily: AppTypography.displayFont,
    fontSize: 22,
    height: 1.05,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
  );

  static const stickerNumbers = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 12,
    height: 1.3,
    fontWeight: FontWeight.w500,
  );

  static const stickerLogo = TextStyle(
    fontFamily: AppTypography.displayFont,
    fontSize: 14,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.4,
  );

  static const statUnit = TextStyle(
    fontFamily: AppTypography.bodyFont,
    fontSize: 10,
    height: 1.1,
    fontWeight: FontWeight.w400,
  );
}
