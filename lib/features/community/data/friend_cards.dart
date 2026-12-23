import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/friend_recipes.dart';
import 'package:nush/features/community/domain/entities/friend_card.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/own_recipes/data/recipes_with_own.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'friend_cards.g.dart';

/// The friends' recipes that are still shared, ready for photo cards, the
/// newest first. Throws the failure when the ingredients can't be read.
@riverpod
Future<List<FriendCard>> friendCards(Ref ref) async {
  final posts = [
    for (final post in ref.watch(friendRecipesProvider))
      if (!post.recipe.isHidden) post,
  ];
  if (posts.isEmpty) return const [];

  switch (await ref.watch(recipesWithOwnProvider).recipes()) {
    case Ok(:final value):
      final byId = {
        for (final recipe in value)
          if (UserRecipeId.isFriends(recipe.id)) recipe.id: recipe,
      };

      return [
        for (final post in posts)
          if (byId[post.recipeId] case final recipe?)
            (post: post, recipe: recipe),
      ];
    case Err(:final failure):
      throw failure;
  }
}

/// The friend's post behind [recipeId], or null for every other recipe.
@riverpod
FriendRecipe? friendPost(Ref ref, String recipeId) {
  return ref
      .watch(friendRecipesProvider)
      .where((post) => post.recipeId == recipeId)
      .firstOrNull;
}
