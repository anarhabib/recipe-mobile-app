import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/data/recipe_catalog.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/food_preferences.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/domain/services/optional_ingredients.dart';

import '../../../../assets/seed/seed_json.dart';

Future<Recipe> seedRecipe(String id) async {
  final catalog = RecipeCatalog.fromJson(await loadSeed());

  return catalog.recipes.firstWhere((recipe) => recipe.id == id);
}

void main() {
  // Built from the seed, so the allergens are the real ones.
  const gluten = FoodPreferences(allergens: {Allergen.gluten});

  test('a recipe with flour is not offered without gluten', () async {
    final recipe = await seedRecipe('pesto-gnocchi');

    expect(FoodSafety.check(recipe, gluten).contains, {Allergen.gluten});
    expect(FoodSafety.isOffered(recipe, gluten), isFalse);
  });

  test('ready stock is hidden unless the user wants a warning', () async {
    final recipe = await seedRecipe('pot-roast');

    expect(FoodSafety.check(recipe, gluten).isUncertain, isTrue);
    expect(FoodSafety.isOffered(recipe, gluten), isFalse);
    expect(
      FoodSafety.isOffered(recipe, gluten.copyWith(hidesUncertain: false)),
      isTrue,
    );
  });

  test('a single food the user dislikes is left out', () async {
    final recipe = await seedRecipe('menemen');
    const noEggs = FoodPreferences(ingredientIds: {'eggs'});

    expect(FoodSafety.check(recipe, noEggs).unwantedIds, {'eggs'});
    expect(FoodSafety.isOffered(recipe, noEggs), isFalse);
  });

  test('without allergen data nothing is called safe', () async {
    final recipe = await seedRecipe('menemen');
    final unknown = recipe.copyWith(
      ingredients: [
        for (final line in recipe.ingredients)
          line.copyWith(ingredient: line.ingredient.copyWith(allergens: null)),
      ],
    );

    expect(FoodSafety.isOffered(unknown, gluten), isFalse);
    expect(FoodSafety.isOffered(unknown, const FoodPreferences()), isTrue);
  });

  test('a recipe a user wrote is never certain', () async {
    final recipe = await seedRecipe('menemen');
    final own = recipe.copyWith(id: 'my:abc');

    expect(FoodSafety.check(own, gluten).isUncertain, isTrue);
    expect(FoodSafety.isOffered(own, gluten), isFalse);
  });

  test('an AI idea stays without everything that may harm', () async {
    final recipe = await seedRecipe('pot-roast');
    final ingredients = [
      for (final line in recipe.ingredients) line.ingredient,
    ];
    final doubtful = FoodSafety.avoidedIds(ingredients, gluten);

    expect(doubtful, isNotEmpty);
    expect(
      FoodSafety.avoidedIds(
        ingredients,
        gluten.copyWith(hidesUncertain: false),
      ),
      isEmpty,
    );
    expect(
      FoodSafety.avoidedIds(ingredients, const FoodPreferences()),
      isEmpty,
    );
  });

  test('a lavash next to a kebab can be left out', () async {
    final recipe = await seedRecipe('lula-kebab');

    expect(FoodSafety.leaveOut(recipe, gluten)?.id, 'thin-lavash');
    expect(FoodSafety.isOffered(recipe, gluten), isTrue);
    expect(FoodSafety.isOffered(recipe, gluten, canLeaveOut: false), isFalse);
  });

  test('leaving out is not offered when it is not enough', () async {
    final recipe = await seedRecipe('lula-kebab');
    const both = FoodPreferences(
      allergens: {Allergen.gluten},
      ingredientIds: {'onion'},
    );

    expect(FoodSafety.leaveOut(recipe, both), isNull);
    expect(FoodSafety.isOffered(recipe, both), isFalse);
  });

  test('every optional ingredient is in its recipe', () async {
    for (final MapEntry(:key, :value) in optionalIngredients.entries) {
      final recipe = await seedRecipe(key);

      expect(
        recipe.ingredients.map((line) => line.ingredient.id),
        contains(value),
        reason: key,
      );
    }
  });
}
