import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/pantry/domain/entities/pantry_item.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/today/domain/services/today_picks.dart';

import '../../../app/seeded_recipe_repository.dart';

void main() {
  late List<Recipe> recipes;
  final today = DateTime(2026, 12, 28);

  setUpAll(() async {
    recipes = await seededRecipes();
  });

  List<Recipe> ranked({
    Map<String, PantryItem> pantry = const {},
    Set<String> eatenIds = const {},
    double? caloriesLeft,
    DateTime? day,
  }) {
    return TodayPicks.ranked(
      recipes,
      pantry: pantry,
      eatenIds: eatenIds,
      today: day ?? today,
      caloriesLeft: caloriesLeft,
    );
  }

  double caloriesOf(Recipe recipe) {
    return NutritionCalculator.perServing(recipe).calories;
  }

  test('what fits the calories left comes first', () {
    final picks = ranked(caloriesLeft: 450);
    final fitting = recipes.where((it) => caloriesOf(it) <= 450).length;

    expect(fitting, inExclusiveRange(0, recipes.length));
    expect(picks.take(fitting).every((it) => caloriesOf(it) <= 450), isTrue);
    expect(picks, hasLength(recipes.length));
  });

  test('food that has to be eaten soon is used first', () {
    final pantry = {
      'eggs': PantryItem(
        id: 'eggs',
        addedAt: today.subtract(const Duration(days: 20)),
      ),
    };

    expect(TodayPicks.soonIds(pantry, today), {'eggs'});
    expect(
      ranked(pantry: pantry).first.ingredients.map((it) => it.ingredient.id),
      contains('eggs'),
    );
  });

  test('food bought today is in no hurry', () {
    final pantry = {'eggs': PantryItem(id: 'eggs', addedAt: today)};

    expect(TodayPicks.soonIds(pantry, today), isEmpty);
  });

  test('a dish eaten lately is left out', () {
    final eaten = recipes.first.id;

    expect(
      ranked(eatenIds: {eaten}).map((it) => it.id),
      isNot(contains(eaten)),
    );
  });

  test('tomorrow starts with other dishes', () {
    final tomorrow = today.add(const Duration(days: 1));

    expect(ranked(day: tomorrow).first.id, isNot(ranked().first.id));
  });
}
