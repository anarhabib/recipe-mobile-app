// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_meal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OwnMealDto _$OwnMealDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_OwnMealDto',
  json,
  ($checkedConvert) {
    final val = _OwnMealDto(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      servings: $checkedConvert('servings', (v) => (v as num).toInt()),
      lines: $checkedConvert(
        'lines',
        (v) => (v as List<dynamic>)
            .map((e) => OwnMealLineDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      isHidden: $checkedConvert('is_hidden', (v) => v as bool? ?? false),
      isEstimate: $checkedConvert('is_estimate', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {'isHidden': 'is_hidden', 'isEstimate': 'is_estimate'},
);

Map<String, dynamic> _$OwnMealDtoToJson(_OwnMealDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'servings': instance.servings,
      'lines': instance.lines,
      'is_hidden': instance.isHidden,
      'is_estimate': instance.isEstimate,
    };
