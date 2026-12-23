import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/own_recipes/data/own_recipe_cards.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'remix_source_of.g.dart';

/// What the recipe with [recipeId] was made from, or null when it isn't a
/// remix.
@riverpod
RemixSource? remixSourceOf(Ref ref, String recipeId) {
  final own = ref.watch(shownOwnRecipeProvider(recipeId));
  if (own != null) return own.remixOf;

  return ref.watch(friendPostProvider(recipeId))?.recipe.remixOf;
}
