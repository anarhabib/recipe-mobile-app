// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BasketEntryDto _$BasketEntryDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_BasketEntryDto',
      json,
      ($checkedConvert) {
        final val = _BasketEntryDto(
          recipeId: $checkedConvert('recipe_id', (v) => v as String),
          servings: $checkedConvert('servings', (v) => (v as num).toInt()),
          ingredientIds: $checkedConvert(
            'ingredient_ids',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          boughtIds: $checkedConvert(
            'bought_ids',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'recipeId': 'recipe_id',
        'ingredientIds': 'ingredient_ids',
        'boughtIds': 'bought_ids',
      },
    );

Map<String, dynamic> _$BasketEntryDtoToJson(_BasketEntryDto instance) =>
    <String, dynamic>{
      'recipe_id': instance.recipeId,
      'servings': instance.servings,
      'ingredient_ids': instance.ingredientIds,
      'bought_ids': instance.boughtIds,
    };
