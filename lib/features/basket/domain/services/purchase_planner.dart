import 'package:nush/features/basket/domain/entities/purchase.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

/// Turns what the recipes need into what a market sells.
///
/// Amounts are in the ingredient's own unit, unrounded.
abstract final class PurchasePlanner {
  /// Loose things are weighed in steps of 50 g: nobody buys 110 g of onion.
  static const weightStep = 50;

  // 0.5 / 0.1 is not always exactly 5, and must not become 6 packs.
  static const _tiny = 1e-6;

  /// What to buy to have at least [amount] of [ingredient].
  static Purchase plan(Ingredient ingredient, double amount) {
    final grams = amount * ingredient.gramsPerUnit;

    return switch (ingredient.sold) {
      final SoldInPacks packs => _packs(packs, grams),
      SoldByWeight() => Purchase.weight(
        (_roundUp(grams / weightStep) * weightStep).toDouble(),
      ),
      SoldByPiece() => Purchase.pieces(_roundUp(amount)),
      SoldByBunch() => const Purchase.bunches(),
      NeverSold() || null => const Purchase.asNeeded(),
    };
  }

  /// How much of [ingredient] is at home after buying for [amount]. Without
  /// a known size it is only [amount] itself.
  static double boughtFor(Ingredient ingredient, double amount) {
    if (amount <= 0) return 0;

    final sold = ingredient.sold;
    final gramsPerPackUnit = sold is SoldInPacks ? sold.gramsPerUnit : 1;

    return switch (plan(ingredient, amount)) {
      PurchasePacks(:final count, :final size) =>
        count * size * gramsPerPackUnit / ingredient.gramsPerUnit,
      PurchaseWeight(:final grams) => grams / ingredient.gramsPerUnit,
      PurchasePieces(:final count) => count.toDouble(),
      PurchaseBunches() || PurchaseAsNeeded() => amount,
    };
  }

  /// Whether [has] is enough for [needs], ignoring rounding errors.
  static bool isEnough(double has, {required double needs}) {
    return has >= needs - _tiny;
  }

  /// As few packs as possible, and then the smallest size that is enough.
  /// Sizes are never mixed, so the list stays easy to read in the shop.
  static Purchase _packs(SoldInPacks sold, double grams) {
    final needed = grams / sold.gramsPerUnit;
    final sizes = [...sold.sizes]..sort();
    final count = _roundUp(needed / sizes.last);

    return Purchase.packs(
      count: count,
      kind: sold.kind,
      size: sizes.firstWhere((size) => isEnough(size * count, needs: needed)),
      unit: sold.unit,
    );
  }

  static int _roundUp(double value) => (value - _tiny).ceil();
}
