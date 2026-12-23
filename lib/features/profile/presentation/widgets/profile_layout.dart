import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/row_icon.dart';

/// Sizes and positions on Profile and Photo credits. The screens have no
/// HTML design, so they follow the Diary and the Basket.
///
/// They place these screens' pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class ProfileLayout {
  /// Side padding of the cards. Texts outside them use the screen's 20 px.
  static const cardSide = 16.0;

  /// The space between a title and the small line under it.
  static const textGap = 4.0;

  // Language switch: the pill sits 3 px inside the capsule on every side,
  // and both have half-circle ends.
  static const languageHeight = 36.0;
  static const languageInset = 3.0;
  static const languagePillMargin = EdgeInsets.symmetric(
    horizontal: languageInset,
    vertical: (AppSpacing.tapTarget - languageHeight) / 2 + languageInset,
  );

  // Rows that open another screen.
  static const rowInset = 10.0;
  static const rowPressedScale = 0.98;
  static final BorderRadius rowRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(RowIcon.size / 2)),
    rowInset,
  );

  /// The round photo of the user.
  static const avatar = 88.0;

  /// The camera on the edge of the user's own photo.
  static const cameraBadge = 30.0;
  static const cameraIcon = 16.0;
  static const cameraRing = 2.0;

  // Account pages.
  static const fieldInset = 20.0;
  static const fieldIcon = 22.0;
  static const brandIcon = 20.0;
  static const spinner = 22.0;
  static const spinnerStroke = 2.5;
  static const stillSpinner = 0.75;

  // Photo credits: the photo sits the same distance from two edges.
  static const creditPhoto = 72.0;
  static const creditInset = 12.0;
  static const BorderRadius creditPhotoRadius = AppRadii.tile;
  static final BorderRadius creditRadius = AppRadii.concentric(
    creditPhotoRadius,
    creditInset,
  );
  static const linkHeight = 36.0;
  static const linkArrow = 16.0;

  // Loading and error.
  static const loadingCardHeight = 132.0;
  static const stateTop = 56.0;
}
