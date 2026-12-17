// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_step_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeStepDto _$RecipeStepDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_RecipeStepDto',
      json,
      ($checkedConvert) {
        final val = _RecipeStepDto(
          stepNumber: $checkedConvert('step_number', (v) => (v as num).toInt()),
          tag: $checkedConvert(
            'tag',
            (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
          ),
          title: $checkedConvert(
            'title',
            (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
          ),
          text: $checkedConvert(
            'text',
            (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
          ),
          timerSeconds: $checkedConvert(
            'timer_seconds',
            (v) => (v as num?)?.toInt(),
          ),
          ingredientIds: $checkedConvert(
            'ingredient_ids',
            (v) =>
                (v as List<dynamic>?)?.map((e) => e as String).toList() ??
                const <String>[],
          ),
          image: $checkedConvert('image', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'stepNumber': 'step_number',
        'timerSeconds': 'timer_seconds',
        'ingredientIds': 'ingredient_ids',
      },
    );

Map<String, dynamic> _$RecipeStepDtoToJson(_RecipeStepDto instance) =>
    <String, dynamic>{
      'step_number': instance.stepNumber,
      'tag': instance.tag,
      'title': instance.title,
      'text': instance.text,
      'timer_seconds': instance.timerSeconds,
      'ingredient_ids': instance.ingredientIds,
      'image': instance.image,
    };
