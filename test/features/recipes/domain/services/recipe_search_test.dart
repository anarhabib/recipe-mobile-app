import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/entities/search_criteria.dart';
import 'package:mise/features/recipes/domain/services/recipe_search.dart';

import '../../../../app/seeded_recipe_repository.dart';
import '../recipe_builders.dart';

void main() {
  late List<Recipe> recipes;
  late List<Kitchen> kitchens;

  setUpAll(() async {
    final repository = seededRecipeRepository();
    recipes = _valueOf(await repository.recipes());
    kitchens = _valueOf(await repository.kitchens());
  });

  List<String> find(SearchCriteria criteria) {
    final found = RecipeSearch.find(recipes, criteria, kitchens: kitchens);

    return [for (final recipe in found) recipe.id];
  }

  List<String> search(String query) => find(SearchCriteria(query: query));

  group('the typed words', () {
    test('find a dish by its name in every language', () {
      for (final query in ['plov', 'sah plov', 'Şah', 'плов', 'shah']) {
        expect(search(query), ['shah-plov'], reason: query);
      }
      expect(search('mərci'), ['red-lentil-soup']);
      expect(search('люля'), ['lula-kebab']);
    });

    test('find dishes by an ingredient', () {
      expect(search('reyhan'), ['pesto-gnocchi']);
      expect(search('лосось'), ['salmon-poke-bowl']);
    });

    test('find dishes by their kitchen', () {
      expect(search('türk'), ['red-lentil-soup', 'menemen']);
    });

    test('must all match, but can match different things', () {
      expect(search('plov zəfəran'), ['shah-plov']);
      expect(search('plov avokado'), isEmpty);
    });

    test('match only the start of words', () {
      expect(search('lov'), isEmpty);
    });

    test('never find water, which is in many dishes', () {
      expect(search('вода'), isEmpty);
    });

    test('that are empty leave every recipe', () {
      expect(search('  '), hasLength(recipes.length));
    });
  });

  test('a match in the name comes before one in the ingredients', () {
    final withRice = testRecipe(
      id: 'bowl',
      ingredients: [RecipeIngredient(ingredient: testIngredient(), amount: 1)],
    );
    final rice = testRecipe(id: 'rice');

    final found = RecipeSearch.find([
      withRice,
      rice,
    ], const SearchCriteria(query: 'rice'));

    expect(found, [rice, withRice]);
  });

  group('filters', () {
    test('keep a category, and fit is worked out', () {
      expect(find(const SearchCriteria(category: .bowl)), [
        'salmon-poke-bowl',
        'black-bean-bowl',
      ]);
      expect(
        find(const SearchCriteria(category: .fit)),
        isNot(contains('shah-plov')),
      );
    });

    test('keep a kitchen', () {
      expect(find(const SearchCriteria(kitchenId: 'it')), ['pesto-gnocchi']);
    });

    test('keep light dishes, and each limit leaves a different number', () {
      final counts = [
        for (final limit in SearchCriteria.calorieChoices)
          find(SearchCriteria(maxCalories: limit)).length,
      ];

      expect(counts, [2, 4, 8]);
    });

    test('count a dish that shows the limit itself as within it', () {
      final dish = testRecipe(
        ingredients: [
          RecipeIngredient(ingredient: testIngredient(), amount: 300.4),
        ],
      );

      expect(
        RecipeSearch.find([dish], const SearchCriteria(maxCalories: 300)),
        [dish],
      );
    });

    test('keep dishes that fit every picked diet', () {
      final halal = testRecipe(id: 'halal', diets: {Diet.halal});
      final both = testRecipe(id: 'both', diets: {Diet.halal, Diet.glutenFree});

      final found = RecipeSearch.find([
        halal,
        both,
      ], const SearchCriteria(diets: {Diet.halal, Diet.glutenFree}));

      expect(found, [both]);
    });

    test('work together with the typed words', () {
      expect(
        find(const SearchCriteria(query: 'quzu', diets: {Diet.glutenFree})),
        ['lamb-dolma'],
      );
    });
  });
}

T _valueOf<T>(Result<T> result) {
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
