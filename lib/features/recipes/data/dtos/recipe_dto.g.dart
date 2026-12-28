// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeDto _$RecipeDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RecipeDto',
  json,
  ($checkedConvert) {
    final val = _RecipeDto(
      id: $checkedConvert('id', (v) => v as String),
      kitchenId: $checkedConvert('kitchen_id', (v) => v as String),
      categories: $checkedConvert(
        'categories',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      title: $checkedConvert(
        'title',
        (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
      ),
      timeMinutes: $checkedConvert('time_minutes', (v) => (v as num).toInt()),
      difficulty: $checkedConvert('difficulty', (v) => v as String),
      servings: $checkedConvert('servings', (v) => (v as num).toInt()),
      diets: $checkedConvert(
        'diets',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      plateColors: $checkedConvert(
        'plate_colors',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      ingredients: $checkedConvert(
        'ingredients',
        (v) => (v as List<dynamic>)
            .map((e) => RecipeIngredientDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      steps: $checkedConvert(
        'steps',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => RecipeStepDto.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <RecipeStepDto>[],
      ),
      image: $checkedConvert('image', (v) => v as String?),
      photoVersion: $checkedConvert(
        'photo_version',
        (v) => (v as num?)?.toInt(),
      ),
      credit: $checkedConvert(
        'credit',
        (v) => v == null
            ? null
            : RecipeCreditDto.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'kitchenId': 'kitchen_id',
    'timeMinutes': 'time_minutes',
    'plateColors': 'plate_colors',
    'photoVersion': 'photo_version',
  },
);

Map<String, dynamic> _$RecipeDtoToJson(_RecipeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kitchen_id': instance.kitchenId,
      'categories': instance.categories,
      'title': instance.title,
      'time_minutes': instance.timeMinutes,
      'difficulty': instance.difficulty,
      'servings': instance.servings,
      'diets': instance.diets,
      'plate_colors': instance.plateColors,
      'ingredients': instance.ingredients,
      'steps': instance.steps,
      'image': instance.image,
      'photo_version': instance.photoVersion,
      'credit': instance.credit,
    };
