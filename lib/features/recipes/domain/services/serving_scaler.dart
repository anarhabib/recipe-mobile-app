import 'package:nush/core/utils/quarters.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';

/// Works out ingredient amounts for a different number of servings.
abstract final class ServingScaler {
  /// The fewest and most servings the stepper allows, as in the design.
  static const minServings = 1;
  static const maxServings = 12;

  /// [amount] is written for [from] servings. Returns the amount for [to]
  /// servings, unrounded.
  static double scale(double amount, {required int from, required int to}) {
    return amount * to / from;
  }

  /// [amount] in [from] servings, scaled to [to] and rounded to what a cook
  /// can measure ([rounded]).
  static double scaledAmount(
    double amount,
    IngredientUnit unit, {
    required int from,
    required int to,
  }) {
    return rounded(scale(amount, from: from, to: to), unit);
  }

  /// Rounds [amount] to what a cook can measure.
  ///
  /// Grams: below 2 g to one decimal (a pinch of saffron), otherwise to a
  /// whole gram. Pieces, sheets and cloves: to the nearest quarter. Spoons:
  /// to a quarter, and below one tablespoon to a quarter teaspoon. Nothing is
  /// rounded down to zero, because the ingredient is still needed.
  static double rounded(double amount, IngredientUnit unit) {
    if (amount <= 0) return 0;

    if (unit == IngredientUnit.tablespoon && amount < 1) {
      return _atLeast((amount * 12).round() / 12, 1 / 12);
    }

    if (unit != IngredientUnit.gram) return Quarters.round(amount);

    if (amount < 2) return _atLeast(_roundTo(amount, 0.1), 0.1);

    return amount.roundToDouble();
  }

  static double _roundTo(double amount, double step) {
    final steps = (amount / step).round();

    // Rebuilt from whole tenths, so 0.1 × 3 gives 0.3, not 0.30000000000000004.
    return (steps * step * 10).round() / 10;
  }

  static double _atLeast(double amount, double smallest) {
    return amount < smallest ? smallest : amount;
  }
}
