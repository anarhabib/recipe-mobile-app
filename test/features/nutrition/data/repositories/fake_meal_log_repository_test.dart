import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/data/repositories/fake_meal_log_repository.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

import '../../../../app/seeded_recipe_repository.dart';

void main() {
  final monday = DateTime(2026, 12, 14);
  final sunday = DateTime(2026, 12, 20);

  Future<List<MealLog>> week({required DateTime today}) async {
    final repository = FakeMealLogRepository(today: today);
    final result = await repository.logsBetween(monday, sunday);

    return (result as Ok<List<MealLog>>).value;
  }

  test('has three meals a day up to today, and none after it', () async {
    final friday = DateTime(2026, 12, 18);
    final logs = await week(today: friday);

    expect(logs, hasLength(15));
    expect(logs.first.date, monday);
    expect(logs.last.date, friday);
  });

  test('only uses recipes that are in the seed', () async {
    final recipes =
        await seededRecipeRepository().recipes() as Ok<List<Recipe>>;
    final ids = {for (final recipe in recipes.value) recipe.id};
    final logs = await week(today: sunday);

    expect(logs, hasLength(21));
    expect(ids, containsAll({for (final log in logs) log.recipeId}));
  });
}
