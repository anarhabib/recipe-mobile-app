import 'dart:math';

import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';

/// Turns the AI's grams into the amounts of an own meal.
abstract final class GuessedLines {
  /// Grams are rounded to 5, because a guess is never closer than that.
  static const _gramStep = 5.0;

  /// Below this, as with oil and spices, every gram counts.
  static const _smallGrams = 10.0;

  /// Pieces and spoons are counted in quarters.
  static const _pieceStep = 0.25;

  /// [lines] in each ingredient's own unit: 100 g of eggs are 2 pieces. An
  /// ingredient this phone doesn't know yet is left out.
  static List<OwnMealLine> toOwnMeal(
    List<GuessedLine> lines,
    Map<String, Ingredient> ingredientsById,
  ) {
    return [
      for (final line in lines)
        if (ingredientsById[line.ingredientId] case final ingredient?)
          OwnMealLine(
            ingredientId: ingredient.id,
            amount: _amountOf(ingredient, line.grams),
          ),
    ];
  }

  static double _amountOf(Ingredient ingredient, double grams) {
    if (ingredient.unit != IngredientUnit.gram) {
      return _rounded(grams / ingredient.gramsPerUnit, _pieceStep);
    }

    return _rounded(grams, grams < _smallGrams ? 1 : _gramStep);
  }

  /// To the nearest [step], and never to nothing.
  static double _rounded(double value, double step) {
    return max((value / step).round() * step, step);
  }
}
