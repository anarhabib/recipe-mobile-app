import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_recipe.g.dart';

/// The dish on the Welcome screen. Its photo and its real numbers per
/// serving come from the seed, like every other dish.
const welcomeRecipeId = 'shah-plov';

/// Loads the Welcome dish. A failure becomes Riverpod's error state, and
/// Welcome then shows the photo area without tags.
@riverpod
Future<Recipe> welcomeRecipe(Ref ref) async {
  final result = await ref
      .watch(recipeRepositoryProvider)
      .recipeById(welcomeRecipeId);

  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
