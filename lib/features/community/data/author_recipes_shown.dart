import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/community/data/hidden_content.dart';
import 'package:nush/features/own_recipes/data/own_recipe_cards.dart';
import 'package:nush/features/own_recipes/data/own_recipes.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'author_recipes_shown.g.dart';

/// The recipes on the profile of the user with [authorId], the newest first.
/// The user's own profile ([isMe]) shows what their followers see.
@riverpod
Future<List<Recipe>> authorRecipesShown(
  Ref ref,
  String authorId, {
  required bool isMe,
}) async {
  if (isMe) {
    final hidden = await ref.watch(hiddenContentProvider.future);
    final sharedIds = {
      for (final own in ref.watch(ownRecipesProvider))
        if (own.isPublishedFor(RecipeAudience.followers) &&
            !hidden.containsKey(own.id))
          own.recipeId,
    };
    final recipes = await ref.watch(ownRecipeCardsProvider.future);

    return [
      for (final recipe in recipes)
        if (sharedIds.contains(recipe.id)) recipe,
    ];
  }

  final cards = await ref.watch(friendCardsProvider.future);

  return [
    for (final card in cards)
      if (card.post.authorId == authorId) card.recipe,
  ];
}
