import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';

/// One recipe together with its kitchen, for the story cards. A failure is
/// thrown, so it becomes the provider's error state.
Future<(Recipe, Kitchen)> recipeWithKitchen(
  RecipeRepository repository,
  String recipeId,
) async {
  final recipe = valueOf(await repository.recipeById(recipeId));
  final kitchens = valueOf(await repository.kitchens());
  final kitchen = kitchens
      .where((kitchen) => kitchen.id == recipe.kitchenId)
      .firstOrNull;
  if (kitchen == null) {
    throw DataFailure(StateError('No kitchen ${recipe.kitchenId}'));
  }

  return (recipe, kitchen);
}

/// What [result] holds, or its failure thrown.
T valueOf<T>(Result<T> result) {
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
