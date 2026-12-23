// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_recipe_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OwnRecipeDto _$OwnRecipeDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_OwnRecipeDto',
      json,
      ($checkedConvert) {
        final val = _OwnRecipeDto(
          id: $checkedConvert('id', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          photo: $checkedConvert('photo', (v) => v as String?),
          kitchenId: $checkedConvert('kitchen_id', (v) => v as String),
          category: $checkedConvert('category', (v) => v as String?),
          difficulty: $checkedConvert('difficulty', (v) => v as String),
          timeMinutes: $checkedConvert(
            'time_minutes',
            (v) => (v as num).toInt(),
          ),
          servings: $checkedConvert('servings', (v) => (v as num).toInt()),
          lines: $checkedConvert(
            'lines',
            (v) => (v as List<dynamic>)
                .map((e) => OwnMealLineDto.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          steps: $checkedConvert(
            'steps',
            (v) => (v as List<dynamic>)
                .map((e) => OwnStepDto.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          isHidden: $checkedConvert('is_hidden', (v) => v as bool),
          visibility: $checkedConvert(
            'visibility',
            (v) => v as String? ?? 'private',
          ),
          remixOf: $checkedConvert('remix_of', (v) => v as String?),
          remixHandle: $checkedConvert('remix_handle', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'kitchenId': 'kitchen_id',
        'timeMinutes': 'time_minutes',
        'isHidden': 'is_hidden',
        'remixOf': 'remix_of',
        'remixHandle': 'remix_handle',
      },
    );

Map<String, dynamic> _$OwnRecipeDtoToJson(_OwnRecipeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo': instance.photo,
      'kitchen_id': instance.kitchenId,
      'category': instance.category,
      'difficulty': instance.difficulty,
      'time_minutes': instance.timeMinutes,
      'servings': instance.servings,
      'lines': instance.lines,
      'steps': instance.steps,
      'is_hidden': instance.isHidden,
      'visibility': instance.visibility,
      'remix_of': instance.remixOf,
      'remix_handle': instance.remixHandle,
    };
