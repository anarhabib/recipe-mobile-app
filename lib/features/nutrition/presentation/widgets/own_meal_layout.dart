import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes of the own meal pieces, from `design/screens/OwnMeal.dc.html`.
///
/// They place these screens' pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class OwnMealLayout {
  // A row on a card: the tile sits the same distance from three edges.
  static const rowInset = 8.0;
  static const rowEnd = 14.0;
  static const tile = 44.0;
  static const chevron = 20.0;
  static const BorderRadius tileRadius = AppRadii.tile;
  static final BorderRadius rowRadius = AppRadii.concentric(
    tileRadius,
    rowInset,
  );

  /// The sheet leaves the screen's top part free, so it reads as a sheet.
  static const sheetMaxShare = 0.86;
  static const grabWidth = 40.0;
  static const grabHeight = 5.0;

  // The numbers card on the own meal page.
  static const numbersPadding = 20.0;
  static const numbersGap = 18.0;

  // The amount sheet.
  static const amountWidth = 64.0;
}
