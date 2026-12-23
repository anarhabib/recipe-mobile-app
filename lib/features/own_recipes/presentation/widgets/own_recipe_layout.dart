import 'package:flutter/painting.dart';
import 'package:nush/core/theme/app_radii.dart';

/// Sizes of the pages for own recipes, from
/// `design/screens/OwnRecipe.dc.html`.
///
/// They place these screens' pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class OwnRecipeLayout {
  static const double photoShape = 4 / 3;
  static const cameraIcon = 32.0;
  static const pillIcon = 16.0;

  /// The lock before "Only you can see them".
  static const lockIcon = 14.0;

  // A step's row: the number sits the same distance from three edges.
  static const stepNumber = 30.0;
  static const stepInset = 10.0;
  static const timerHeight = 26.0;
  static const timerIcon = 13.0;
  static final BorderRadius stepRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(stepNumber / 2)),
    stepInset,
  );

  // The step sheet.
  static const stepLines = 4;
  static const stepMostLines = 8;
  static const timerWidth = 64.0;
  static const minutesWidth = 52.0;
}
