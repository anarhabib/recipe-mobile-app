import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/services/category_filter.dart';

import '../recipe_builders.dart';

// One serving of [grams] of the test ingredient: 1 kcal and 0.1 g of
// protein per gram.
Recipe _servingOf(double grams) {
  return testRecipe(
    ingredients: [
      RecipeIngredient(ingredient: testIngredient(), amount: grams),
    ],
  );
}

List<String> _ids(List<Recipe> recipes) {
  return [for (final recipe in recipes) recipe.id];
}

void main() {
  group('CategoryFilter.isFit', () {
    test('counts exactly 150 kcal and 15 g of protein as fit', () {
      expect(CategoryFilter.isFit(_servingOf(150)), isTrue);
    });

    test('counts exactly 500 kcal as fit', () {
      expect(CategoryFilter.isFit(_servingOf(500)), isTrue);
    });

    test('too little protein is not fit', () {
      expect(CategoryFilter.isFit(_servingOf(140)), isFalse);
    });

    test('too many kilocalories is not fit', () {
      expect(CategoryFilter.isFit(_servingOf(501)), isFalse);
    });
  });

  group('CategoryFilter.recipesFor', () {
    final recipes = [
      testRecipe(id: 'plov'),
      testRecipe(id: 'poke', kitchenId: 'jp', categories: {.bowl}),
      testRecipe(
        id: 'menemen',
        kitchenId: 'tr',
        categories: {.breakfast},
        ingredients: [
          RecipeIngredient(ingredient: testIngredient(), amount: 300),
        ],
      ),
      testRecipe(id: 'soup', kitchenId: 'tr', categories: {.soup}),
    ];

    test('keeps the recipes stored with the category, in order', () {
      expect(_ids(CategoryFilter.recipesFor(recipes, .bowl)), ['poke']);
      expect(_ids(CategoryFilter.recipesFor(recipes, .hearty)), ['plov']);
      expect(_ids(CategoryFilter.recipesFor(recipes, .breakfast)), ['menemen']);
    });

    test('works out fit from the nutrition, not a stored tag', () {
      expect(_ids(CategoryFilter.recipesFor(recipes, .fit)), ['menemen']);
    });

    test('shows the picked kitchen for kitchens', () {
      final turkish = CategoryFilter.recipesFor(
        recipes,
        .kitchens,
        kitchenId: 'tr',
      );

      expect(_ids(turkish), ['menemen', 'soup']);
    });

    test('shows nothing for kitchens until a kitchen is picked', () {
      expect(CategoryFilter.recipesFor(recipes, .kitchens), isEmpty);
    });

    test('is empty when no recipe fits', () {
      expect(CategoryFilter.recipesFor([recipes.first], .fit), isEmpty);
    });

    test('lists every meal category in the order Discover shows them', () {
      expect(MealCategory.values, [
        MealCategory.pantry,
        MealCategory.friends,
        MealCategory.goals,
        MealCategory.bowl,
        MealCategory.fit,
        MealCategory.breakfast,
        MealCategory.hearty,
        MealCategory.fastFood,
        MealCategory.sweets,
        MealCategory.kitchens,
      ]);
    });
  });
}
