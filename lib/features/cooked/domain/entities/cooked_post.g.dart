// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cooked_post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CookedPost _$CookedPostFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CookedPost',
  json,
  ($checkedConvert) {
    final val = _CookedPost(
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      userId: $checkedConvert('user_id', (v) => v as String),
      handle: $checkedConvert('handle', (v) => v as String),
      photo: $checkedConvert('photo', (v) => v as String),
      cookedAt: $checkedConvert(
        'cooked_at',
        (v) => DateTime.parse(v as String),
      ),
      displayName: $checkedConvert('display_name', (v) => v as String?),
      authorPhoto: $checkedConvert('author_photo', (v) => v as String?),
      isMine: $checkedConvert('is_mine', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'userId': 'user_id',
    'cookedAt': 'cooked_at',
    'displayName': 'display_name',
    'authorPhoto': 'author_photo',
    'isMine': 'is_mine',
  },
);

Map<String, dynamic> _$CookedPostToJson(_CookedPost instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'handle': instance.handle,
      'photo': instance.photo,
      'cooked_at': instance.cookedAt.toIso8601String(),
      'display_name': instance.displayName,
      'author_photo': instance.authorPhoto,
      'is_mine': instance.isMine,
    };
