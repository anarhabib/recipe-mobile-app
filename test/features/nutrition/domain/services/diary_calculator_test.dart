import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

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
      dish: MealDish.recipe(id),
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

  test('finds own meals and counts their servings', () {
    final own = OwnMealCalculator.summarize(
      const OwnMeal(
        id: 'mine',
        name: 'Mine',
        servings: 2,
        lines: [OwnMealLine(ingredientId: 'rice', amount: 400)],
      ),
      {'rice': testIngredient()},
    );
    final ownLog = MealLog(
      date: DateTime(2026, 12, 18),
      slot: MealSlot.lunch,
      dish: const MealDish.own('mine'),
    );

    final meals = DiaryCalculator.meals(
      [ownLog, log(MealSlot.lunch, id: 'mine')],
      [recipe],
      ownMeals: [own],
    );

    // A recipe with the same id as an own meal is not mixed up with it.
    expect(meals, hasLength(1));
    expect(meals.single.nameIn('az'), 'Mine');
    expect(meals.single.recipe, isNull);
    expect(meals.single.nutrition.calories, 200);
  });

  test('leaves out a meal whose own meal is gone', () {
    final ownLog = MealLog(
      date: DateTime(2026, 12, 18),
      slot: MealSlot.lunch,
      dish: const MealDish.own('gone'),
    );

    expect(DiaryCalculator.meals([ownLog], [recipe]), isEmpty);
  });
}
