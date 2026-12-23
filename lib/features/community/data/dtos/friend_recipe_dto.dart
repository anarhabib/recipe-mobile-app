import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';

part 'friend_recipe_dto.freezed.dart';
part 'friend_recipe_dto.g.dart';

/// A friend's recipe as the server sends it and the phone saves it.
@freezed
abstract class FriendRecipeDto with _$FriendRecipeDto {
  const factory({
    required String authorId,
    required String handle,
    required String? displayName,
    required String? authorPhoto,
    required DateTime sharedAt,
    required OwnRecipeDto recipe,
  }) = _FriendRecipeDto;

  const new _();

  factory fromJson(Map<String, Object?> json) =>
      _$FriendRecipeDtoFromJson(json);

  factory fromEntity(FriendRecipe post) {
    return FriendRecipeDto(
      authorId: post.authorId,
      handle: post.handle,
      displayName: post.displayName,
      authorPhoto: post.authorPhoto,
      sharedAt: post.sharedAt,
      recipe: OwnRecipeDto.fromEntity(post.recipe),
    );
  }

  FriendRecipe toEntity() {
    return FriendRecipe(
      authorId: authorId,
      handle: handle,
      displayName: displayName,
      authorPhoto: authorPhoto,
      sharedAt: sharedAt,
      recipe: recipe.toEntity(),
    );
  }
}
