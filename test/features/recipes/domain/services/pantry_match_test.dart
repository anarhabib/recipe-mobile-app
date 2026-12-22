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

List<String> _ready(List<Recipe> recipes, Set<String> pantryIds) {
  return [
    for (final recipe in PantryMatch.ready(recipes, pantryIds)) recipe.id,
  ];
}

List<String> _almost(List<Recipe> recipes, Set<String> pantryIds) {
  return [
    for (final recipe in PantryMatch.almostReady(recipes, pantryIds)) recipe.id,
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

  test('a missing basic is named but hides no recipe', () {
    final recipe = _recipeOf('soup', ['lentils', 'salt', 'sugar']);
    final gap = PantryMatch.gapOf(recipe, {'lentils', 'sugar'});

    expect(gap.count, 0);
    expect([for (final basic in gap.basics) basic.id], ['salt']);
    expect(_ready([recipe], {'lentils'}), ['soup']);
    // Salt alone suggests nothing.
    expect(_almost([recipe], {'salt'}), isEmpty);
  });

  test('cooking oil is a basic, butter is not', () {
    final fried = _recipeOf('fried', ['potato', 'sunflower-oil']);
    final mash = _recipeOf('mash', ['potato', 'butter']);

    expect(_ready([fried, mash], {'potato'}), ['fried']);
    expect(_almost([fried, mash], {'potato'}), ['mash']);
  });

  group('PantryMatch lists', () {
    test('keep what is ready apart from what misses something', () {
      final recipes = [
        _recipeOf('two', ['rice', 'a', 'b']),
        _recipeOf('one', ['rice', 'a']),
        _recipeOf('none', ['rice']),
        _recipeOf('one-more', ['rice', 'c']),
      ];

      expect(_ready(recipes, {'rice'}), ['none']);
      expect(_almost(recipes, {'rice'}), ['one', 'one-more', 'two']);
    });

    test('leaves out a recipe that misses more than two', () {
      final recipes = [
        _recipeOf('three', ['rice', 'a', 'b', 'c']),
        _recipeOf('two', ['rice', 'a', 'b']),
      ];

      expect(_almost(recipes, {'rice'}), ['two']);
    });

    test('leaves out a short recipe with nothing at home', () {
      final recipes = [
        _recipeOf('toast', ['bread', 'butter']),
      ];

      expect(_almost(recipes, {'rice'}), isEmpty);
      expect(_almost(recipes, {}), isEmpty);
      expect(_ready(recipes, {}), isEmpty);
    });
  });
}
