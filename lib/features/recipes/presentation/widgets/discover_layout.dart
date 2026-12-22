import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// Sizes and positions on Discover, from `design/screens/Home.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class DiscoverLayout {
  // Category chips. The photo sits 5 px from the chip's edge: 4 px of
  // padding plus the 1 px border.
  static const chipHeight = 44.0;
  static const chipPhoto = 34.0;
  static const chipIcon = 18.0;
  static const chipStart = 4.0;
  static const chipEnd = 14.0;
  static const chipBorderAlpha = 0.75;
  static const collageGap = 1.0;

  // World kitchen chips.
  static const kitchenChipHeight = 34.0;
  static const kitchenChipSide = 13.0;

  /// A second row of choices rises this far (34).
  static const choiceRise = 16.0;

  // The filters in search end in an arrow.
  static const facetEnd = 10.0;
  static const facetArrow = 18.0;

  // Photo cards.
  static const cardHeight = 250.0;

  /// From these widths a list of cards has two and three columns.
  static const twoColumnsFrom = 560.0;
  static const threeColumnsFrom = 900.0;

  static int columnsFor(double width) {
    if (width < twoColumnsFrom) return 1;

    return width < threeColumnsFrom ? 2 : 3;
  }

  /// Next to the deck: up to two rows of cards, in two columns if the pane
  /// is wide enough.
  static const moreRows = 2;
  static const moreTwoColumnsFrom = 440.0;
  static const cardPressScale = 0.98;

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

  /// The heart button on a listed card, in a circle as tall as the pill.
  /// Its tap area is bigger, so it starts closer to the edge.
  static const heartIcon = 18.0;
  static const double heartInset =
      pillInset - (AppSpacing.tapTarget - pillHeight) / 2;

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

  /// A card grows from this size as it comes in (7).
  static const cardEnterScale = 0.96;

  // Loading and error: where their content starts below the headline.
  static const stateTop = 56.0;
}
