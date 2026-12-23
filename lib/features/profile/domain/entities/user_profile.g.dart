// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UserProfile', json, ($checkedConvert) {
      final val = _UserProfile(
        id: $checkedConvert('id', (v) => v as String),
        handle: $checkedConvert('handle', (v) => v as String?),
        photo: $checkedConvert('photo', (v) => v as String?),
        plan: $checkedConvert(
          'plan',
          (v) =>
              $enumDecodeNullable(
                _$UserPlanEnumMap,
                v,
                unknownValue: UserPlan.free,
              ) ??
              UserPlan.free,
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'handle': instance.handle,
      'photo': instance.photo,
      'plan': _$UserPlanEnumMap[instance.plan]!,
    };

const _$UserPlanEnumMap = {UserPlan.free: 'free', UserPlan.plus: 'plus'};
