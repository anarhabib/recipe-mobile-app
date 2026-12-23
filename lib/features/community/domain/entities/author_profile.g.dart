// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthorProfile _$AuthorProfileFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_AuthorProfile',
      json,
      ($checkedConvert) {
        final val = _AuthorProfile(
          id: $checkedConvert('id', (v) => v as String),
          handle: $checkedConvert('handle', (v) => v as String),
          displayName: $checkedConvert('display_name', (v) => v as String?),
          bio: $checkedConvert('bio', (v) => v as String?),
          photo: $checkedConvert('photo', (v) => v as String?),
          isFollowing: $checkedConvert(
            'is_following',
            (v) => v as bool? ?? false,
          ),
          recipeCount: $checkedConvert(
            'recipe_count',
            (v) => (v as num?)?.toInt() ?? 0,
          ),
          followerCount: $checkedConvert(
            'follower_count',
            (v) => (v as num?)?.toInt() ?? 0,
          ),
          followingCount: $checkedConvert(
            'following_count',
            (v) => (v as num?)?.toInt() ?? 0,
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'displayName': 'display_name',
        'isFollowing': 'is_following',
        'recipeCount': 'recipe_count',
        'followerCount': 'follower_count',
        'followingCount': 'following_count',
      },
    );

Map<String, dynamic> _$AuthorProfileToJson(_AuthorProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'handle': instance.handle,
      'display_name': instance.displayName,
      'bio': instance.bio,
      'photo': instance.photo,
      'is_following': instance.isFollowing,
      'recipe_count': instance.recipeCount,
      'follower_count': instance.followerCount,
      'following_count': instance.followingCount,
    };
