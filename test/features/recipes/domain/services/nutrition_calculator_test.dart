import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

import '../recipe_builders.dart';

void main() {
  group('NutritionCalculator.perServing', () {
    test('scales per-100 g values to the amount in grams', () {
      final recipe = testRecipe(
        ingredients: [
          RecipeIngredient(ingredient: testIngredient(), amount: 250),
        ],
      );

      final nutrition = NutritionCalculator.perServing(recipe);

      expect(nutrition.calories, 250);
      expect(nutrition.protein, 25);
      expect(nutrition.carbs, 25);
      expect(nutrition.fat, 25);
      expect(nutrition.fiber, 25);
    });

    test('turns counted units into grams', () {
      final lavash = testIngredient(
        id: 'lavash',
        unit: IngredientUnit.sheet,
        gramsPerUnit: 50,
      );
      final recipe = testRecipe(
        ingredients: [RecipeIngredient(ingredient: lavash, amount: 2)],
      );

      // 2 sheets × 50 g = 100 g.
      expect(NutritionCalculator.perServing(recipe).calories, 100);
    });

    test('adds up every ingredient and shares it between servings', () {
      final recipe = testRecipe(
        servings: 4,
        ingredients: [
          RecipeIngredient(ingredient: testIngredient(), amount: 300),
          RecipeIngredient(ingredient: testIngredient(id: 'oil'), amount: 100),
        ],
      );

      expect(NutritionCalculator.perServing(recipe).calories, 100);
    });

    test('is zero for a recipe without ingredients', () {
      final nutrition = NutritionCalculator.perServing(testRecipe());

      expect(nutrition.calories, 0);
    });
  });

  group('with the real seed file', () {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Per-serving estimates worked out outside the app: the recipe research
    // in docs/SEED_FIXES.md for plov, gnocchi and soup, and the hand sums of
    // task 2.7 for the bowls. They are rounded, so 12% is allowed.
    const expectedCalories = {
      'shah-plov': 930,
      'pesto-gnocchi': 675,
      'salmon-poke-bowl': 750,
      'black-bean-bowl': 710,
      'red-lentil-soup': 330,
    };

    for (final MapEntry(key: id, value: calories) in expectedCalories.entries) {
      test('$id has about $calories kcal per serving', () async {
        final result = await FakeRecipeRepository().recipeById(id);
        final recipe = switch (result) {
          Ok(:final value) => value,
          Err(:final failure) => fail('$failure'),
        };

        final nutrition = NutritionCalculator.perServing(recipe);

        expect(nutrition.calories, closeTo(calories, calories * 0.12));
      });
    }
  });
}
