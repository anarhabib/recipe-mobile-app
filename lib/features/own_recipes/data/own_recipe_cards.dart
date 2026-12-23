import 'package:mise/core/errors/result.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_recipe_cards.g.dart';

/// The user's finished recipes, ready for photo cards, the newest first.
/// Throws the failure when the ingredients can't be read.
@riverpod
Future<List<Recipe>> ownRecipeCards(Ref ref) async {
  final shownIds = {
    for (final own in ref.watch(ownRecipesProvider))
      if (!own.isHidden) own.recipeId,
  };
  if (shownIds.isEmpty) return const [];

  return switch (await ref.watch(recipesWithOwnProvider).recipes()) {
    Ok(:final value) => [
      for (final recipe in value)
        if (OwnRecipe.idIn(recipe.id) != null && shownIds.contains(recipe.id))
          recipe,
    ],
    Err(:final failure) => throw failure,
  };
}

/// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
/// app's recipes, and for a deleted one that the diary still shows.
@riverpod
OwnRecipe? shownOwnRecipe(Ref ref, String recipeId) {
  final id = OwnRecipe.idIn(recipeId);

  return ref
      .watch(ownRecipesProvider)
      .where((own) => own.id == id && !own.isHidden)
      .firstOrNull;
}

/// How many recipes the user has, with drafts.
@riverpod
int ownRecipeCount(Ref ref) {
  return ref.watch(ownRecipesProvider).where((own) => !own.isHidden).length;
}
