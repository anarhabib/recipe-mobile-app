// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_recipe_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FriendRecipeDto _$FriendRecipeDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_FriendRecipeDto',
      json,
      ($checkedConvert) {
        final val = _FriendRecipeDto(
          authorId: $checkedConvert('author_id', (v) => v as String),
          handle: $checkedConvert('handle', (v) => v as String),
          displayName: $checkedConvert('display_name', (v) => v as String?),
          authorPhoto: $checkedConvert('author_photo', (v) => v as String?),
          sharedAt: $checkedConvert(
            'shared_at',
            (v) => DateTime.parse(v as String),
          ),
          recipe: $checkedConvert(
            'recipe',
            (v) => OwnRecipeDto.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'authorId': 'author_id',
        'displayName': 'display_name',
        'authorPhoto': 'author_photo',
        'sharedAt': 'shared_at',
      },
    );

Map<String, dynamic> _$FriendRecipeDtoToJson(_FriendRecipeDto instance) =>
    <String, dynamic>{
      'author_id': instance.authorId,
      'handle': instance.handle,
      'display_name': instance.displayName,
      'author_photo': instance.authorPhoto,
      'shared_at': instance.sharedAt.toIso8601String(),
      'recipe': instance.recipe,
    };
