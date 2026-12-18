import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes and positions on the Basket, from `design/screens/Basket.dc.html`.
///
/// They place this screen's pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class BasketLayout {
  static const listSide = 16.0;
  static const orderSide = 12.0;
  static const riseDistance = 22.0;

  /// The order card stays above the tab bar only when the header leaves
  /// this much room for it and the list. Otherwise it scrolls with them.
  static const pinnedRoom = 560.0;

  /// Height of the soft edge where the list goes under the order card.
  static const listFade = 24.0;

  // Recipe cards: the photo's circle and the card's corner are concentric.
  static const photo = 34.0;
  static const groupInset = 13.0;
  static final BorderRadius groupRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(photo / 2)),
    groupInset,
  );

  // Item rows. The design fades bought rows to 50%; 70% on the name alone
  // keeps it readable (4.5:1), and the amount and tick stay as they are.
  static const boughtOpacity = 0.7;
  static const rowPressedScale = 0.98;

  /// How far a number moves while it swaps (animation 37).
  static const numberShift = 8.0;

  // Order card: its corners run parallel to the 60 px circle and button.
  static const orderCircle = 60.0;
  static const orderIcon = 24.0;
  static const orderInset = 9.0;
  static final BorderRadius orderRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(orderCircle / 2)),
    orderInset,
  );

  // Order button.
  static const knob = 44.0;
  static const knobInset = 8.0;
  static const knobArrow = 20.0;
  static const spinner = 20.0;
  static const spinnerStroke = 2.4;
  static const labelBlur = 6.0;

  // Loading, error and empty.
  static const loadingGroupHeight = 260.0;
  static const stateTop = 56.0;
}
