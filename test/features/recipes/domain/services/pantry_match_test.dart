import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/entities/sold_as.dart';
import 'package:mise/features/recipes/domain/services/pantry_match.dart';

import '../recipe_builders.dart';

Recipe _recipeOf(String id, List<String> ingredientIds) {
  return testRecipe(
    id: id,
    ingredients: [
      for (final ingredientId in ingredientIds)
        RecipeIngredient(
          ingredient: testIngredient(id: ingredientId),
          amount: 100,
        ),
    ],
  );
}

List<String> _closest(List<Recipe> recipes, Set<String> pantryIds) {
  return [
    for (final recipe in PantryMatch.closestFirst(recipes, pantryIds))
      recipe.id,
  ];
}

void main() {
  group('PantryMatch.missingCount', () {
    test('counts what is not at home', () {
      final recipe = _recipeOf('plov', ['rice', 'lamb', 'onion']);

      expect(PantryMatch.missingCount(recipe, {'rice', 'salt'}), 2);
      expect(PantryMatch.missingCount(recipe, {'rice', 'lamb', 'onion'}), 0);
    });

    test('never counts tap water', () {
      final tea = testRecipe(
        ingredients: [
          RecipeIngredient(
            ingredient: testIngredient(id: 'water', sold: const SoldAs.never()),
            amount: 200,
          ),
        ],
      );

      expect(PantryMatch.missingCount(tea, {}), 0);
    });

    test('counts an ingredient that is listed twice once', () {
      final recipe = _recipeOf('pie', ['flour', 'butter', 'butter']);

      expect(PantryMatch.missingCount(recipe, {'flour'}), 1);
    });
  });

  group('PantryMatch.closestFirst', () {
    test('puts the fewest missing first, and equals keep their order', () {
      final recipes = [
        _recipeOf('two', ['rice', 'a', 'b']),
        _recipeOf('one', ['rice', 'a']),
        _recipeOf('none', ['rice']),
        _recipeOf('one-more', ['rice', 'c']),
      ];

      expect(_closest(recipes, {'rice'}), ['none', 'one', 'one-more', 'two']);
    });

    test('leaves out a recipe that misses more than three', () {
      final recipes = [
        _recipeOf('four', ['rice', 'a', 'b', 'c', 'd']),
        _recipeOf('three', ['rice', 'a', 'b', 'c']),
      ];

      expect(_closest(recipes, {'rice'}), ['three']);
    });

    test('leaves out a short recipe with nothing at home', () {
      final recipes = [
        _recipeOf('toast', ['bread', 'butter']),
      ];

      expect(_closest(recipes, {'rice'}), isEmpty);
      expect(_closest(recipes, {}), isEmpty);
    });
  });
}
