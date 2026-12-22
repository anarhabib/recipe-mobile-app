import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/keep_at_home_button.dart';

/// Sizes and positions on the Basket, from `design/screens/Basket.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class BasketLayout {
  static const listSide = 16.0;
  static const shareSide = 12.0;

  /// Height of the soft edge where the list goes under the share bar.
  static const listFade = 24.0;

  // The list's card: its corner runs parallel to the "now at home" pill.
  // The pill is drawn inside a taller tap area, so the top needs less.
  static const listInset = 18.0;
  static const double listInsetTop =
      listInset - (AppSpacing.tapTarget - KeepAtHomeButton.height) / 2;
  static const listInsetBottom = 12.0;
  static final BorderRadius listRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(KeepAtHomeButton.height / 2)),
    listInset,
  );

  // An item's name gets a little more room than what to buy.
  static const nameFlex = 5;
  static const purchaseFlex = 4;

  // Item rows. The design fades bought rows to 50%; 70% on the name alone
  // keeps it readable (4.5:1), and the amount and tick stay as they are.
  static const boughtOpacity = 0.7;
  static const rowPressedScale = 0.98;

  /// As wide as `DrawCheck`, so the names stand in one column.
  static const tick = 24.0;

  static const ownItemLength = 60;

  /// How far a number moves while it swaps (animation 37).
  static const numberShift = 8.0;

  // The WhatsApp button's logo and the share button's icon.
  static const shareLogo = 22.0;
  static const shareIcon = 22.0;

  // Loading, error and empty.
  static const loadingListHeight = 260.0;
  static const stateTop = 56.0;
}
