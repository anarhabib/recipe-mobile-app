// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeatureFlag _$FeatureFlagFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_FeatureFlag',
  json,
  ($checkedConvert) {
    final val = _FeatureFlag(
      key: $checkedConvert('key', (v) => v as String),
      enabled: $checkedConvert('enabled', (v) => v as bool),
      planRequired: $checkedConvert(
        'plan_required',
        (v) => $enumDecode(_$UserPlanEnumMap, v),
      ),
      minAppVersion: $checkedConvert('min_app_version', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'planRequired': 'plan_required',
    'minAppVersion': 'min_app_version',
  },
);

Map<String, dynamic> _$FeatureFlagToJson(_FeatureFlag instance) =>
    <String, dynamic>{
      'key': instance.key,
      'enabled': instance.enabled,
      'plan_required': _$UserPlanEnumMap[instance.planRequired]!,
      'min_app_version': instance.minAppVersion,
    };

const _$UserPlanEnumMap = {UserPlan.free: 'free', UserPlan.plus: 'plus'};
