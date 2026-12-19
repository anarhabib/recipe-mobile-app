import 'dart:convert';
import 'dart:io';

import 'package:mise/features/recipes/data/dtos/seed_dto.dart';
import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/data/sources/recipe_local_source.dart';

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

/// [_testRecipeIds] from the real seed, read straight from disk. The rest is
/// left out, so a new recipe doesn't break the tests of the screens.
/// `test/assets/seed/` checks the whole file.
///
/// Widget tests run on a fake clock. The app reads the big seed file on a
/// background isolate, which never finishes there, so screens would stay on
/// their loading state.
FakeRecipeRepository seededRecipeRepository() {
  return FakeRecipeRepository(source: _DiskSeedSource());
}

class _DiskSeedSource extends RecipeLocalSource {
  @override
  Future<SeedDto> loadSeed() async {
    final text = File(RecipeLocalSource.seedPath).readAsStringSync();
    final seed = SeedDto.fromJson(jsonDecode(text) as Map<String, Object?>);

    final recipes = [
      for (final id in _testRecipeIds)
        seed.recipes.singleWhere((recipe) => recipe.id == id),
    ];
    final usedIds = {
      for (final recipe in recipes)
        for (final line in recipe.ingredients) line.ingredientId,
    };
    final ingredients = seed.ingredients
        .where((ingredient) => usedIds.contains(ingredient.id))
        .toList();

    return seed.copyWith(recipes: recipes, ingredients: ingredients);
  }
}
