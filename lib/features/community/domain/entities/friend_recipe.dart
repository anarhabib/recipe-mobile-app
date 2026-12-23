import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/photos/own_photo_name.dart';
import 'package:mise/features/community/domain/entities/person.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:mise/features/recipes/domain/entities/user_recipe_id.dart';

part 'friend_recipe.freezed.dart';

/// A recipe that somebody the user follows shares with their followers, or
/// somebody in the user's family with the family.
@freezed
abstract class FriendRecipe with _$FriendRecipe {
  const factory({
    required String authorId,

    /// The author's unique name, without the @.
    required String handle,
    required DateTime sharedAt,

    /// The recipe as its author wrote it. Hidden when it is no longer
    /// shared: the days it was eaten keep their numbers.
    required OwnRecipe recipe,
    String? displayName,

    /// The file name of the author's own photo.
    String? authorPhoto,
  }) = _FriendRecipe;

  const new _();

  Person get author => Person(
    id: authorId,
    handle: handle,
    displayName: displayName,
    photo: authorPhoto,
    isFollowing: true,
  );

  /// Whether only the family sees it, and not the author's followers.
  bool get isForFamily => recipe.audience == RecipeAudience.family;

  /// Its id among all recipes. The server writes the same one.
  String get recipeId => '${UserRecipeId.friendPrefix}$authorId:${recipe.id}';

  /// What a recipe has as its image, or null without a photo.
  String? get image {
    final photo = recipe.photo;

    return photo == null ? null : OwnPhotoName.imageBy(authorId, photo);
  }
}
