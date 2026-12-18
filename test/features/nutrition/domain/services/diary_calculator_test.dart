import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

import '../../../recipes/domain/recipe_builders.dart';

void main() {
  // 200 g of food with 100 kcal and 10 g of each nutrient per 100 g.
  final recipe = testRecipe(
    id: 'rice-bowl',
    ingredients: [RecipeIngredient(ingredient: testIngredient(), amount: 200)],
  );

  MealLog log(MealSlot slot, {String id = 'rice-bowl', double servings = 1}) {
    return MealLog(
      date: DateTime(2026, 12, 18),
      slot: slot,
      recipeId: id,
      servings: servings,
    );
  }

  test('counts the servings that were eaten', () {
    final meals = DiaryCalculator.meals(
      [log(MealSlot.lunch, servings: 1.5)],
      [recipe],
    );

    expect(meals.single.nutrition.calories, 300);
    expect(meals.single.nutrition.fiber, 30);
  });

  test('puts breakfast before dinner', () {
    final meals = DiaryCalculator.meals(
      [log(MealSlot.dinner), log(MealSlot.breakfast)],
      [recipe],
    );

    expect(
      [for (final meal in meals) meal.log.slot],
      [MealSlot.breakfast, MealSlot.dinner],
    );
  });

  test('leaves out a meal whose recipe is gone', () {
    final meals = DiaryCalculator.meals(
      [log(MealSlot.lunch, id: 'deleted')],
      [recipe],
    );

    expect(meals, isEmpty);
  });

  test('adds the meals up, and no meals are zero', () {
    final meals = DiaryCalculator.meals(
      [log(MealSlot.lunch), log(MealSlot.dinner, servings: 2)],
      [recipe],
    );

    expect(DiaryCalculator.total(meals).calories, 600);
    expect(DiaryCalculator.total(meals).protein, 60);
    expect(DiaryCalculator.total([]).calories, 0);
  });
}
