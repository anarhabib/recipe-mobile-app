import 'package:flutter/painting.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';

/// Sizes on the daily goals and body pages. They have no HTML design, so
/// they follow Profile's rows.
abstract final class GoalsLayout {
  /// The gap between the stepper and the row's edge, without the glass line.
  static const double rowInset = AppSpacing.gap10;

  static const rowPadding = EdgeInsets.fromLTRB(
    AppSpacing.gap18,
    rowInset,
    rowInset,
    rowInset,
  );

  /// Runs parallel to the stepper's half-circle ends.
  static final BorderRadius rowRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(AppSpacing.tapTarget / 2)),
    rowInset + AppGlass.lineWidth,
  );

  /// Room for `5.000`.
  static const amountWidth = 52.0;

  // The body page.
  static const choicePadding = EdgeInsets.symmetric(
    horizontal: AppSpacing.gap18,
    vertical: AppSpacing.gap12,
  );
  static const choiceTextGap = 2.0;
  static const choicePressedScale = 0.98;

  /// Room for `120,5` in a number field.
  static const numberWidth = 72.0;
  static const problemIcon = 18.0;
}
