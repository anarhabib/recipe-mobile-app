/// Sizes of the "I cooked it too" strip and the page with its photos
/// (`docs/DESIGN.md` §8).
///
/// They place these pieces and are not part of the shared spacing scale in
/// `AppSpacing`.
abstract final class CookedLayout {
  /// A photo in the strip, and the least size of the tile with the +.
  static const tile = 72.0;
  static const tileFill = 0.5;
  static const addIcon = 22.0;

  /// On the page and before sharing.
  static const double photoShape = 4 / 3;

  /// On the page, the photo is the same distance from three edges.
  static const cardInset = 8.0;
  static const avatar = 36.0;

  /// From this width the photos stand in two columns.
  static const twoColumnsFrom = 520.0;
}
