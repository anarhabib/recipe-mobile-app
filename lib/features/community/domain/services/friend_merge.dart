import 'package:nush/features/community/domain/entities/friend_recipe.dart';

/// Brings the server's answer together with the friends' recipes that are
/// on the phone.
abstract final class FriendMerge {
  /// [shared] is everything the user may see now. A recipe that is gone from
  /// it is forgotten, or only hidden while [countedIds] (the diary, the plan
  /// and the basket) still need its numbers.
  static List<FriendRecipe> merge({
    required List<FriendRecipe> saved,
    required List<FriendRecipe> shared,
    required Set<String> countedIds,
  }) {
    final sharedIds = {for (final post in shared) post.recipeId};

    return [
      ...shared,
      for (final post in saved)
        if (!sharedIds.contains(post.recipeId) &&
            countedIds.contains(post.recipeId))
          _hidden(post),
    ];
  }

  static FriendRecipe _hidden(FriendRecipe post) {
    return post.copyWith(
      recipe: post.recipe.copyWith(isHidden: true, photo: null),
    );
  }
}
