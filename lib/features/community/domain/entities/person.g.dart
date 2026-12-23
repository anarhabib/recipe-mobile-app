// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Person _$PersonFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Person',
  json,
  ($checkedConvert) {
    final val = _Person(
      id: $checkedConvert('id', (v) => v as String),
      handle: $checkedConvert('handle', (v) => v as String),
      displayName: $checkedConvert('display_name', (v) => v as String?),
      photo: $checkedConvert('photo', (v) => v as String?),
      isFollowing: $checkedConvert('is_following', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'displayName': 'display_name',
    'isFollowing': 'is_following',
  },
);

Map<String, dynamic> _$PersonToJson(_Person instance) => <String, dynamic>{
  'id': instance.id,
  'handle': instance.handle,
  'display_name': instance.displayName,
  'photo': instance.photo,
  'is_following': instance.isFollowing,
};
