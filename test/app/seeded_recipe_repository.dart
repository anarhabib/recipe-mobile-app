import 'dart:convert';
import 'dart:io';

import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/features/recipes/data/repositories/supabase_recipe_repository.dart';
import 'package:mise/features/recipes/data/sources/recipe_remote_source.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

/// Ten recipes whose names, order and numbers the tests rely on.
const _testRecipeIds = [
  'shah-plov',
  'qutab-greens',
  'lamb-dolma',
  'kuku-herbs',
  'lula-kebab',
  'pesto-gnocchi',
  'salmon-poke-bowl',
  'black-bean-bowl',
  'red-lentil-soup',
  'menemen',
];

/// [_testRecipeIds] from the real seed, read straight from disk instead of
/// the server. The rest is left out, so a new recipe doesn't break the tests
/// of the screens. `test/assets/seed/` checks the whole file.
RecipeRepository seededRecipeRepository() {
  return SupabaseRecipeRepository(
    source: _DiskSource(),
    store: MemoryLocalStore(),
  );
}

typedef _Json = Map<String, Object?>;

class _DiskSource implements RecipeRemoteSource {
  static _Json _readSeed() {
    final text = File('assets/seed/recipes.json').readAsStringSync();

    return jsonDecode(text) as _Json;
  }

  @override
  Future<int> loadVersion() async => 1;

  @override
  Future<List<_Json>> loadSteps(String recipeId) async {
    final recipe = _listOf(
      _readSeed(),
      'recipes',
    ).singleWhere((recipe) => recipe['id'] == recipeId);

    return _listOf(recipe, 'steps');
  }

  @override
  Future<_Json> loadCatalog() async {
    final seed = _readSeed();

    final allRecipes = _listOf(seed, 'recipes');
    final recipes = [
      for (final id in _testRecipeIds)
        allRecipes.singleWhere((recipe) => recipe['id'] == id),
    ];
    final usedIds = {
      for (final recipe in recipes)
        for (final line in _listOf(recipe, 'ingredients'))
          line['ingredient_id'],
    };
    final ingredients = [
      for (final ingredient in _listOf(seed, 'ingredients'))
        if (usedIds.contains(ingredient['id'])) ingredient,
    ];

    return {...seed, 'recipes': recipes, 'ingredients': ingredients};
  }

  static List<_Json> _listOf(_Json json, String key) {
    return (json[key]! as List<Object?>).cast<_Json>();
  }
}
