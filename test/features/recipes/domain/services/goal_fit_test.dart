import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/goal_fit.dart';

import '../recipe_builders.dart';

// One serving of [grams] of the test ingredient: 1 kcal, 0.1 g of protein
// and 0.1 g of fiber per gram.
Recipe _servingOf(double grams) {
  return testRecipe(
    id: 'dish-${grams.round()}',
    ingredients: [
      RecipeIngredient(ingredient: testIngredient(), amount: grams),
    ],
  );
}

Nutrition _left({required double calories, double protein = 30}) {
  return Nutrition(
    calories: calories,
    protein: protein,
    carbs: 0,
    fat: 0,
    fiber: protein,
  );
}

List<String> _ids(List<Recipe> recipes) {
  return [for (final recipe in recipes) recipe.id];
}

void main() {
  group('GoalFit.suggest', () {
    final recipes = [_servingOf(200), _servingOf(700), _servingOf(400)];

    test('leaves out dishes with more kcal than are left', () {
      final shown = GoalFit.suggest(recipes, _left(calories: 600));

      expect(_ids(shown), isNot(contains('dish-700')));
    });

    test('puts the dish that fills more protein and fiber first', () {
      final shown = GoalFit.suggest(recipes, _left(calories: 600));

      expect(_ids(shown), ['dish-400', 'dish-200']);
    });

    test('counts exactly the kcal left as fitting', () {
      final shown = GoalFit.suggest(recipes, _left(calories: 400));

      expect(_ids(shown), ['dish-400', 'dish-200']);
    });

    test('keeps the order of equals', () {
      final full = [_servingOf(500), _servingOf(450)];
      final shown = GoalFit.suggest(full, _left(calories: 600));

      expect(_ids(shown), ['dish-500', 'dish-450']);
    });

    test('suggests nothing when the day is as good as done', () {
      expect(GoalFit.suggest(recipes, _left(calories: 149)), isEmpty);
      expect(GoalFit.suggest(recipes, null), isEmpty);
    });

    test('a nutrient with nothing left adds nothing', () {
      final serving = _left(calories: 200, protein: 20);

      expect(GoalFit.scoreOf(serving, _left(calories: 600, protein: 0)), 0);
    });
  });

  test('GoalFit.leftOf never goes below zero', () {
    const goals = Nutrition(
      calories: 2000,
      protein: 50,
      carbs: 275,
      fat: 78,
      fiber: 28,
    );
    final left = GoalFit.leftOf(goals, _left(calories: 1200, protein: 60));

    expect(left.calories, 800);
    expect(left.protein, 0);
    expect(left.fiber, 0);
    expect(left.carbs, 275);
  });
}
