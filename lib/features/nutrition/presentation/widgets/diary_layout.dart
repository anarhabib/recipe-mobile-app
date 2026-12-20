import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes and positions on the Diary, from `design/screens/Nutrition.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class DiaryLayout {
  /// Side padding of the cards. Texts outside them use the screen's 20 px.
  static const cardSide = 16.0;

  static const addHeight = 44.0;
  static const addIcon = 18.0;

  // Week strip: the pill's corners run parallel to the strip's (24 px).
  static const weekInset = 6.0;
  static const dayPadding = 8.0;
  static const dayGap = 2.0;
  static const dayNameAlpha = 0.75;

  // How the day went: a tint behind the day and a tiny badge on its corner.
  // It stays clear of the strip's round corner on the first and last day.
  static const dayTintGap = 1.5;
  static const reachedAlpha = 0.6;
  static const missedAlpha = 0.18;
  static const resultBadge = 14.0;
  static const resultTop = -0.5;
  static const resultRight = 1.0;
  static const resultIcon = 10.0;
  static const BorderRadius dayRadius = AppRadii.listCardSmall;

  // A day with a plan: a dot in the day's bottom padding.
  static const planDot = 5.0;
  static const planDotBottom = 1.5;

  // The "Ate it" pill at the end of today's planned meal, in a 44 px tap
  // area.
  static const ateItHeight = 34.0;
  static const ateItIcon = 16.0;

  // The week switch and the plan card.
  static const planBarHeight = 8.0;
  static const planTrackAlpha = 0.16;
  static final BorderRadius weekRadius = AppRadii.concentric(
    dayRadius,
    weekInset,
  );

  // Rings. The HTML gives the radius of each line's middle (80, 60, 42), so
  // a ring's size is twice that plus its line width.
  static const ringsBox = 180.0;
  static const outerRing = 174.0;
  static const outerStroke = 14.0;
  static const middleRing = 132.0;
  static const middleStroke = 12.0;
  static const innerRing = 94.0;
  static const innerStroke = 10.0;
  static const ringTrackAlpha = 0.16;

  /// The number fits inside the inner ring, which is 74 px wide there.
  static const ringTextWidth = 68.0;

  static const goalDot = 8.0;
  static const goalAlpha = 0.8;

  // Meal rows: the photo sits the same distance from three edges.
  static const mealPhoto = 44.0;
  static const mealInset = 9.0;
  static const mealEnd = 18.0;
  static const mealPressedScale = 0.98;
  static const BorderRadius mealPhotoRadius = AppRadii.tile;
  static final BorderRadius mealRadius = AppRadii.concentric(
    mealPhotoRadius,
    mealInset,
  );

  // Loading and error.
  static const loadingWeekHeight = 64.0;
  static const loadingCardHeight = 220.0;
  static const stateTop = 56.0;
}
