// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_meal_line_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OwnMealLineDto _$OwnMealLineDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_OwnMealLineDto', json, ($checkedConvert) {
      final val = _OwnMealLineDto(
        ingredientId: $checkedConvert('ingredient_id', (v) => v as String),
        amount: $checkedConvert('amount', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'ingredientId': 'ingredient_id'});

Map<String, dynamic> _$OwnMealLineDtoToJson(_OwnMealLineDto instance) =>
    <String, dynamic>{
      'ingredient_id': instance.ingredientId,
      'amount': instance.amount,
    };
