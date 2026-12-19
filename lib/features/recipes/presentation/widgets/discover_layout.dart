import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes and positions on Discover, from `design/screens/Home.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class DiscoverLayout {
  // Each block rises this far as it fades in.
  static const riseDistance = 24.0;

  // Category chips. The photo sits 5 px from the chip's edge: 4 px of
  // padding plus the 1 px border.
  static const chipHeight = 44.0;
  static const chipPhoto = 34.0;
  static const chipIcon = 18.0;
  static const chipStart = 4.0;
  static const chipEnd = 14.0;
  static const chipPressScale = 0.94;
  static const chipBorderAlpha = 0.75;
  static const collageGap = 1.0;

  // World kitchen chips.
  static const kitchenChipHeight = 34.0;
  static const kitchenChipSide = 13.0;

  // The filters in search end in an arrow.
  static const facetEnd = 10.0;
  static const facetArrow = 18.0;

  // Photo cards.
  static const cardHeight = 250.0;
  static const cardPressScale = 0.97;

  /// The white arrow circle in the card's top right corner.
  static const knobSize = 44.0;
  static const knobInset = 8.0;
  static const knobArrow = 20.0;

  /// The card's corners run parallel to the arrow circle in them (30 px).
  static final BorderRadius cardRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(knobSize / 2)),
    knobInset,
  );

  static const titleLeft = 20.0;
  static const titleTop = 18.0;
  static const titleRight = 80.0;

  /// The numbers pill: 17 px round, 13 px from the edge, so 30 px again.
  static const pillHeight = 34.0;
  static const pillInset = 13.0;

  /// The heart on a favorite's card, in a circle as tall as the pill.
  static const heartIcon = 18.0;

  // The dark shade over the photo. The design fades it from 58% right away;
  // here it stays at 57% behind the title and kitchen, which keeps the small
  // white text at 4.5:1 even on a white photo.
  static const shadeTop = 0.6;
  static const shadeText = 0.57;

  /// In pixels from the top: the end of the kitchen's line under a title
  /// of two lines.
  static const shadeTextEnd = 96.0;

  static const shadeClearAt = 0.6;
  static const shadeBottom = 0.35;

  // Card entrance (7).
  static const revealRise = 36.0;
  static const revealInset = 0.22;
  static const photoSettle = 1.2;
  static const pillRise = 10.0;
  static const pillBlur = 6.0;

  // Loading and error: where their content starts below the headline.
  static const stateTop = 56.0;
}
