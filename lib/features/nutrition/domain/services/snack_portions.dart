import 'package:mise/features/recipes/domain/entities/food_group.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';

/// What people eat between meals, and how much of it at once. The calories
/// still come from the ingredient; this only suggests an amount.
abstract final class SnackPortions {
  /// Shown first in the snack list, before the user types.
  static const suggested = [
    'walnuts',
    'hazelnuts',
    'almonds',
    'pistachios',
    'dried-apricots',
    'raisins',
    'dates',
    'prunes',
    'dried-figs',
    'apple',
    'banana',
    'apricot',
    'pear',
    'mandarin',
    'grapes',
    'yogurt',
    'kefir',
    'dark-chocolate',
  ];

  /// A piece this light, such as a date, is eaten a few at a time.
  static const _smallPiece = 20;
  static const _smallPieces = 3.0;

  /// A handful of nuts or dried fruit, or a few squares of chocolate.
  static const _handful = 30.0;

  /// A bowl of fruit, or a glass of kefir.
  static const _bowl = 150.0;
  static const _glass = 200.0;
  static const _otherGrams = 100.0;

  /// In the ingredient's own unit.
  static double defaultAmount(Ingredient food) {
    if (food.unit == IngredientUnit.piece) {
      return food.gramsPerUnit < _smallPiece ? _smallPieces : 1;
    }
    if (food.unit != IngredientUnit.gram) return 1;

    return switch (food.healthPer100g?.group) {
      FoodGroup.nuts ||
      FoodGroup.driedFruit ||
      FoodGroup.addedSugar => _handful,
      FoodGroup.fruit => _bowl,
      FoodGroup.dairy => _glass,
      _ => _otherGrams,
    };
  }
}
