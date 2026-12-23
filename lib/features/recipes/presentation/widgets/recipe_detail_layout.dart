import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';

/// How tall the photo is, and how much of the screen's height the sheet
/// covers at rest and pulled up (0 to 1).
typedef RecipeDetailFrame = ({
  double photoHeight,
  double sheetRest,
  double sheetFull,
});

/// Sizes and positions on Recipe detail, from `design/screens/Recipe.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class RecipeDetailLayout {
  /// The icon of the note about salt, fat and sugar.
  static const noteIcon = 18.0;

  // Top: the round buttons over the full-width photo.
  static const headerIcon = 22.0;

  /// How far the basket's number sticks out of its button.
  static const badgeOut = 2.0;

  /// The sheet starts at this share of the screen's height: 384 of 844.
  static const double sheetTopShare = 384 / 844;

  /// The photo runs this far under the sheet's round top corners.
  static const photoOverlap = 36.0;

  /// The last part of a photo's way to its card, in which it fades into the
  /// card's own photo.
  static const photoLanding = 0.12;

  /// The first part of that way, in which its corners become the card's.
  static const photoRounding = 0.35;

  /// The dark shade at the top of the photo, behind the round buttons.
  static const shadeHeight = 140.0;
  static const shadeAlpha = 0.45;
  static const lightShadeAlpha = 0.85;

  // Wide screens: the photo at the left takes 5 of 12 parts, and the page
  // next to it the rest.
  static const int photoFlex = 5;
  static const int pageFlex = 7;

  // Sheet.

  /// A flick faster than this (pixels per second) moves the sheet its way,
  /// however short it was.
  static const sheetFlick = 300.0;
  static const sheetRise = 40.0;
  static const sheetSide = 22.0;
  static const titleGap = 2.0;

  /// Between the last row and the bottom buttons' bar, scrolled to the end.
  static const double scrollGap = AppSpacing.gap22;
  static const handleWidth = 40.0;
  static const handleHeight = 5.0;
  static const handleTop = 10.0;

  // Amounts that change with the servings (14).
  static const numberShift = 8.0;

  // Nutrition card (13).
  static const ring = 76.0;
  static const ringStroke = 8.0;
  static const barHeight = 6.0;
  static const barLabelGap = 3.0;

  // Ingredient rows (15).

  /// The tile's gap to the row's edge on the top, bottom and start: 10 px
  /// of padding plus the 1 px glass line, so the row's radius is
  /// concentric with the tile's (12 + 11 = 23).
  static const double rowInset = AppSpacing.gap10 + AppGlass.lineWidth;

  /// The amount and tick sit a little further from the end.
  static const double rowEndInset = AppSpacing.gap12 + AppGlass.lineWidth;

  /// From this width the ingredients are in two columns.
  static const twoColumnsFrom = 520.0;
  static const rowHaveFill = 0.35;
  static const rowPressedScale = 0.98;

  // Bottom buttons (16).
  static const footerTop = 20.0;
  static const footerFill = 0.92;
  static const howToFlex = 12;
  static const basketFlex = 16;
  static const buttonIcon = 18.0;
  static const howToFill = 0.5;
  static const inBasketFill = 0.6;
  static const inBasketBorder = 2.0;
  static const morphScale = 0.96;

  /// The feedback sheet's Send button while it does nothing.
  static const disabledOpacity = 0.4;

  /// The space under the bottom buttons. [safeBottom] is what the phone
  /// keeps free, such as for an iPhone's home bar.
  static double footerBottom(double safeBottom) {
    return math.max(AppSpacing.navBottom, safeBottom + AppSpacing.gap12);
  }

  /// Room under the last row, so it can scroll above the bottom buttons.
  static double scrollEnd(double safeBottom) {
    return footerTop +
        AppSpacing.ctaHeight +
        footerBottom(safeBottom) +
        scrollGap;
  }

  /// The photo and sheet on a screen of [size]. The design is 390 × 844;
  /// shorter phones keep the same shares. Pulled up, the sheet stops under
  /// the round buttons, which start below [safeTop] (the status bar).
  static RecipeDetailFrame frameFor(Size size, {required double safeTop}) {
    const buttons = AppSpacing.screenTop + AppSpacing.tapTarget;
    final fullTop = safeTop + buttons + AppSpacing.gap8;

    return (
      photoHeight: size.height * sheetTopShare + photoOverlap,
      sheetRest: 1 - sheetTopShare,
      sheetFull: 1 - fullTop / size.height,
    );
  }
}
