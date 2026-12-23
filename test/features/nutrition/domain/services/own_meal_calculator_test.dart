import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';

import '../../../../app/seeded_recipe_repository.dart';

void main() {
  late Map<String, Ingredient> ingredientsById;

  setUpAll(() async {
    final result = await seededRecipeRepository().allIngredients();
    final ingredients = (result as Ok<List<Ingredient>>).value;
    ingredientsById = {for (final item in ingredients) item.id: item};
  });

  // The design's example (design/screens/OwnMeal.dc.html), from the seed.
  const bread = OwnMeal(
    id: 'bread',
    name: 'Pendir-çörək',
    servings: 2,
    lines: [
      OwnMealLine(ingredientId: 'tandoor-bread', amount: 200),
      OwnMealLine(ingredientId: 'motal', amount: 100),
      OwnMealLine(ingredientId: 'tomato', amount: 2),
      OwnMealLine(ingredientId: 'cucumber', amount: 200),
    ],
  );

  test('adds up a serving from the ingredients of both seed files', () {
    final summary = OwnMealCalculator.summarize(bread, ingredientsById);

    expect(summary.lines, hasLength(4));
    expect(summary.perServing.calories.round(), 444);
    expect(summary.perServing.protein.round(), 18);
    expect(summary.perServing.carbs.round(), 66);
    expect(summary.perServing.fat.round(), 12);
    expect(summary.total.calories.round(), 888);
  });

  test('marks a meal with a similar food as approximate', () {
    const oats = OwnMeal(
      id: 'oats',
      name: 'Bananlı yulaf',
      lines: [
        OwnMealLine(ingredientId: 'oats', amount: 60),
        OwnMealLine(ingredientId: 'milk', amount: 200),
        OwnMealLine(ingredientId: 'banana', amount: 1),
        OwnMealLine(ingredientId: 'honey', amount: 1),
      ],
    );

    final summary = OwnMealCalculator.summarize(oats, ingredientsById);

    expect(summary.isApproximate, isFalse);
    expect(summary.perServing.calories.round(), 518);
    expect(
      OwnMealCalculator.summarize(bread, ingredientsById).isApproximate,
      isTrue,
    );
  });

  test('takes the heaviest ingredient for the place of the photo', () {
    final summary = OwnMealCalculator.summarize(bread, ingredientsById);

    // Tomatoes: 2 × 120 g, more than the 200 g of bread or cucumber.
    expect(summary.icon, IngredientIcon.tomato);
    expect(summary.colors.first, ingredientsById['tomato']?.color);
  });

  test('leaves an ingredient the server no longer has out of the numbers', () {
    final meal = bread.copyWith(
      lines: [
        ...bread.lines,
        const OwnMealLine(ingredientId: 'gone', amount: 100),
      ],
    );

    final summary = OwnMealCalculator.summarize(meal, ingredientsById);

    expect(summary.lines, hasLength(4));
    expect(summary.meal.lines, hasLength(5));
    expect(summary.perServing.calories.round(), 444);
  });

  test('gives an empty meal no icon and no calories', () {
    const empty = OwnMeal(id: 'empty', name: 'Boş');

    final summary = OwnMealCalculator.summarize(empty, ingredientsById);

    expect(summary.icon, isNull);
    expect(summary.perServing.calories, 0);
  });
}
