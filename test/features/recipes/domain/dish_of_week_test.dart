import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/dish_of_week.dart';

import '../../../assets/seed/seed_recipes.dart';

void main() {
  late List<Recipe> recipes;

  setUpAll(() async => recipes = await loadSeedRecipes());

  test('there is no dish without recipes', () {
    expect(DishOfWeek.of(const [], DateTime(2026, 12, 23)), isNull);
  });

  test('the dish stays from Monday to Sunday, in any order', () {
    final monday = DishOfWeek.of(recipes, DateTime(2026, 12, 21));
    final sunday = DishOfWeek.of(
      recipes.reversed.toList(),
      DateTime(2026, 12, 27),
    );

    expect(monday, isNotNull);
    expect(sunday?.id, monday?.id);
  });

  test('the next Monday brings another dish', () {
    final now = DishOfWeek.of(recipes, DateTime(2026, 12, 27));
    final next = DishOfWeek.of(recipes, DateTime(2026, 12, 28));

    expect(next?.id, isNot(now?.id));
  });
}
