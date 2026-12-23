/// The ids of recipes that users wrote. The diary, the basket and the
/// favorites keep them next to the ids of the app's own recipes.
abstract final class UserRecipeId {
  /// One of the user's own, such as `my:k3x9`.
  static const ownPrefix = 'my:';

  /// One of somebody the user follows: `by:`, the author's id, `:` and the
  /// recipe's id.
  static const friendPrefix = 'by:';

  static bool isFriends(String recipeId) => recipeId.startsWith(friendPrefix);

  /// Whether a user wrote the recipe, not we.
  static bool isUsers(String recipeId) {
    return recipeId.startsWith(ownPrefix) || isFriends(recipeId);
  }
}
