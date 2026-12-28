import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/services/teaspoon_weights.dart';

/// How an amount is said in a kitchen. Only the words change: the amount
/// itself, and so the nutrition, stays as it is.
sealed class KitchenMeasure {
  const new();

  /// [amount] of the ingredient [ingredientId], counted in [unit].
  factory of(double amount, IngredientUnit unit, {String? ingredientId}) {
    return switch (unit) {
      IngredientUnit.gram => _spoonsOfGrams(amount, ingredientId),
      IngredientUnit.tablespoon when _isOddPart(amount) => TeaspoonMeasure(
        amount * _teaspoonsPerTablespoon,
      ),
      _ => UnitMeasure(amount),
    };
  }

  /// A spice, salt or oil from this many grams is weighed.
  static const _weighedFrom = 5;

  /// Less than this much of a teaspoon is a pinch.
  static const _pinchBelow = 0.125;

  /// Saffron is used by the pinch up to a gram, although by weight that is
  /// more than a teaspoon of threads (Anar, 2026-12-28).
  static const _saffronPinchBelow = 1;

  /// How close to a quarter a part of a tablespoon has to be to stay one.
  static const _nearQuarter = 0.049;

  static const _teaspoonsPerTablespoon = 3;

  static KitchenMeasure _spoonsOfGrams(double grams, String? ingredientId) {
    final perTeaspoon = teaspoonGrams[ingredientId];
    if (perTeaspoon == null || grams <= 0 || grams >= _weighedFrom) {
      return UnitMeasure(grams);
    }

    final teaspoons = grams / perTeaspoon;
    final isPinch =
        teaspoons < _pinchBelow ||
        (ingredientId == 'saffron' && grams < _saffronPinchBelow);

    return isPinch ? const PinchMeasure() : TeaspoonMeasure(teaspoons);
  }

  /// A third or a sixth of a tablespoon has no spoon of its own.
  static bool _isOddPart(double tablespoons) {
    if (tablespoons <= 0 || tablespoons >= 1) return false;

    final quarter = (tablespoons * 4).round() / 4;

    return (tablespoons - quarter).abs() > _nearQuarter;
  }
}

/// [amount] in the ingredient's own unit.
final class UnitMeasure extends KitchenMeasure {
  const new(this.amount);

  final double amount;
}

/// [count] teaspoons.
final class TeaspoonMeasure extends KitchenMeasure {
  const new(this.count);

  final double count;
}

/// Too little for any spoon.
final class PinchMeasure extends KitchenMeasure {
  const new();
}
