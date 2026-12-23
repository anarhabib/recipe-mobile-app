import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/can_share_recipes.dart';
import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/community/data/repositories/family_repository_provider.dart';
import 'package:mise/features/community/domain/entities/family.dart';
import 'package:mise/features/own_recipes/data/own_recipe_cards.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'my_family.g.dart';

/// The user's family, or null without one. Asked for again each time a page
/// needs it: somebody else can change it. Throws the failure.
@riverpod
Future<Family?> myFamily(Ref ref) async {
  if (!ref.watch(canShareRecipesProvider)) return null;

  return switch (await ref.watch(familyRepositoryProvider).myFamily()) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}

/// What the family shares: the others' recipes, the newest first, and then
/// the user's own.
@riverpod
Future<List<Recipe>> familyRecipes(Ref ref) async {
  final ownIds = {
    for (final own in ref.watch(ownRecipesProvider))
      if (own.isPublishedFor(RecipeAudience.family)) own.recipeId,
  };
  // Both are asked for before waiting, so neither is forgotten meanwhile.
  final (others, own) = await (
    ref.watch(friendCardsProvider.future),
    ref.watch(ownRecipeCardsProvider.future),
  ).wait;

  return [
    for (final card in others)
      if (card.post.isForFamily) card.recipe,
    for (final recipe in own)
      if (ownIds.contains(recipe.id)) recipe,
  ];
}
