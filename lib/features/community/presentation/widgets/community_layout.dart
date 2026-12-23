import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes of the pages about other people, from the community canvas
/// (`docs/DESIGN.md` §8).
///
/// They place these screens' pieces and are not part of the shared spacing
/// scale in `AppSpacing`.
abstract final class CommunityLayout {
  /// The photo in a row of a list, the same distance from three edges.
  static const rowAvatar = 44.0;
  static const rowInset = 10.0;
  static const rowPressedScale = 0.98;
  static final BorderRadius rowRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(rowAvatar / 2)),
    rowInset,
  );

  /// The photo of a recipe's author on Recipe detail.
  static const lineAvatar = 28.0;

  /// A member of the family, with the name under the photo.
  static const memberAvatar = 60.0;
  static const memberWidth = 76.0;

  /// The follow button in a row.
  static const smallButton = 36.0;
  static const smallButtonSide = 14.0;

  /// The card with a profile's three numbers.
  static const numbersInset = 14.0;
  static const bioWidth = 320.0;
}
