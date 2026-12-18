import 'dart:convert';
import 'dart:io';

import 'package:mise/features/recipes/data/dtos/seed_dto.dart';
import 'package:mise/features/recipes/data/repositories/fake_recipe_repository.dart';
import 'package:mise/features/recipes/data/sources/recipe_local_source.dart';

/// The real seed recipes, read straight from disk.
///
/// Widget tests run on a fake clock. The app reads the 51 KB seed file on a
/// background isolate, which never finishes there, so screens would stay on
/// their loading state.
FakeRecipeRepository seededRecipeRepository() {
  return FakeRecipeRepository(source: _DiskSeedSource());
}

class _DiskSeedSource extends RecipeLocalSource {
  @override
  Future<SeedDto> loadSeed() async {
    final text = File(RecipeLocalSource.seedPath).readAsStringSync();

    return SeedDto.fromJson(jsonDecode(text) as Map<String, Object?>);
  }
}
