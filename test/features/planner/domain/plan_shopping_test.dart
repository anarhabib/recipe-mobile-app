import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/planner/domain/services/plan_shopping.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

import '../../recipes/domain/recipe_builders.dart';

final _today = DateTime(2026, 12, 18);

final _plov = testRecipe(
  id: 'plov',
  ingredients: [
    RecipeIngredient(ingredient: testIngredient(id: 'rice'), amount: 100),
    RecipeIngredient(ingredient: testIngredient(id: 'lamb'), amount: 100),
  ],
);

MealLog _plan(String id, {int inDays = 1}) {
  return MealLog(
    date: DateTime(_today.year, _today.month, _today.day + inDays),
    slot: MealSlot.dinner,
    dish: MealDish.recipe(id),
  );
}

List<BasketEntry> _entries(
  List<MealLog> plans, {
  Set<String> pantry = const {},
  List<BasketEntry> basket = const [],
  List<Recipe>? recipes,
}) {
  return PlanShopping.entriesFor(
    plans: plans,
    recipes: recipes ?? [_plov],
    pantryIds: pantry,
    basket: basket,
    today: _today,
  );
}

void main() {
  test('a recipe planned twice is bought for two servings', () {
    final entries = _entries([_plan('plov'), _plan('plov', inDays: 2)]);

    expect(entries, [
      const BasketEntry(
        recipeId: 'plov',
        servings: 2,
        ingredientIds: ['rice', 'lamb'],
      ),
    ]);
  });

  test('leaves out what is at home, past plans and own meals', () {
    final entries = _entries(
      [
        _plan('plov'),
        _plan('plov', inDays: -1),
        MealLog(
          date: _today,
          slot: MealSlot.lunch,
          dish: const MealDish.own('x'),
        ),
      ],
      pantry: {'rice'},
    );

    expect(entries.single.ingredientIds, ['lamb']);
    expect(entries.single.servings, 1);
  });

  test('adds nothing when the basket already has it', () {
    const inBasket = BasketEntry(
      recipeId: 'plov',
      servings: 2,
      ingredientIds: ['rice', 'lamb'],
    );

    expect(_entries([_plan('plov')], basket: [inBasket]), isEmpty);
  });

  test('adds nothing when everything is at home', () {
    expect(_entries([_plan('plov')], pantry: {'rice', 'lamb'}), isEmpty);
  });

  test('counts an ingredient two recipes need once', () {
    final soup = testRecipe(
      id: 'soup',
      ingredients: [
        RecipeIngredient(ingredient: testIngredient(id: 'rice'), amount: 50),
      ],
    );
    final entries = _entries(
      [_plan('plov'), _plan('soup')],
      recipes: [_plov, soup],
    );

    expect(PlanShopping.itemCount(entries), 2);
  });
}
