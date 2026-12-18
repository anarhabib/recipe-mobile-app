import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'welcome_recipe.g.dart';

/// The dish behind the Welcome screen. Its photo and its name, which
/// screen readers read, come from the seed like every other dish.
const welcomeRecipeId = 'salmon-poke-bowl';

/// Loads the Welcome dish. A failure becomes Riverpod's error state, and
/// Welcome then shows its dark background without the photo.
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
