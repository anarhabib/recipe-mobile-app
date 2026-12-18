// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_log_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MealLogDto _$MealLogDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MealLogDto', json, ($checkedConvert) {
      final val = _MealLogDto(
        date: $checkedConvert('date', (v) => v as String),
        slot: $checkedConvert('slot', (v) => $enumDecode(_$MealSlotEnumMap, v)),
        recipeId: $checkedConvert('recipe_id', (v) => v as String),
        servings: $checkedConvert('servings', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'recipeId': 'recipe_id'});

Map<String, dynamic> _$MealLogDtoToJson(_MealLogDto instance) =>
    <String, dynamic>{
      'date': instance.date,
      'slot': _$MealSlotEnumMap[instance.slot]!,
      'recipe_id': instance.recipeId,
      'servings': instance.servings,
    };

const _$MealSlotEnumMap = {
  MealSlot.breakfast: 'breakfast',
  MealSlot.lunch: 'lunch',
  MealSlot.dinner: 'dinner',
  MealSlot.snack: 'snack',
};
