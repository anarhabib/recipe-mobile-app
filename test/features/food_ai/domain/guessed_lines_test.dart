import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/food_ai/domain/entities/guessed_line.dart';
import 'package:mise/features/food_ai/domain/services/guessed_lines.dart';
import 'package:mise/features/food_ai/domain/services/portion_steps.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

import '../../../app/seeded_recipe_repository.dart';

void main() {
  late Map<String, Ingredient> byId;

  setUpAll(() async {
    final result = await seededRecipeRepository().allIngredients();
    byId = {
      for (final ingredient in (result as Ok<List<Ingredient>>).value)
        ingredient.id: ingredient,
    };
  });

  test('grams become the unit of the ingredient, rounded', () {
    const guess = [
      GuessedLine(ingredientId: 'cooked-buckwheat', grams: 178),
      GuessedLine(ingredientId: 'butter', grams: 7),
      // An egg weighs 50 g, an onion 110 g.
      GuessedLine(ingredientId: 'eggs', grams: 100),
      GuessedLine(ingredientId: 'onion', grams: 4),
      GuessedLine(ingredientId: 'unknown', grams: 100),
    ];

    expect(GuessedLines.toOwnMeal(guess, byId), const [
      OwnMealLine(ingredientId: 'cooked-buckwheat', amount: 180),
      OwnMealLine(ingredientId: 'butter', amount: 7),
      OwnMealLine(ingredientId: 'eggs', amount: 2),
      OwnMealLine(ingredientId: 'onion', amount: 0.25),
    ]);
  });

  test('a portion moves by halves and never reaches zero', () {
    expect(PortionSteps.more(1), 1.5);
    expect(PortionSteps.less(1), 0.5);
    expect(PortionSteps.canLess(0.5), isFalse);
    expect(PortionSteps.canMore(10), isFalse);
  });
}
