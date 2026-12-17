// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_ingredient_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeIngredientDto _$RecipeIngredientDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RecipeIngredientDto', json, ($checkedConvert) {
      final val = _RecipeIngredientDto(
        ingredientId: $checkedConvert('ingredient_id', (v) => v as String),
        amount: $checkedConvert('amount', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'ingredientId': 'ingredient_id'});

Map<String, dynamic> _$RecipeIngredientDtoToJson(
  _RecipeIngredientDto instance,
) => <String, dynamic>{
  'ingredient_id': instance.ingredientId,
  'amount': instance.amount,
};
