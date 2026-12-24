// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngredientDto _$IngredientDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_IngredientDto',
      json,
      ($checkedConvert) {
        final val = _IngredientDto(
          id: $checkedConvert('id', (v) => v as String),
          name: $checkedConvert(
            'name',
            (v) => LocalizedText.fromJson(v as Map<String, dynamic>),
          ),
          unit: $checkedConvert('unit', (v) => v as String),
          gramsPerUnit: $checkedConvert(
            'grams_per_unit',
            (v) => (v as num).toDouble(),
          ),
          caloriesPer100g: $checkedConvert(
            'calories_per_100g',
            (v) => (v as num).toDouble(),
          ),
          protein: $checkedConvert('protein', (v) => (v as num).toDouble()),
          carbs: $checkedConvert('carbs', (v) => (v as num).toDouble()),
          fat: $checkedConvert('fat', (v) => (v as num).toDouble()),
          fiber: $checkedConvert('fiber', (v) => (v as num).toDouble()),
          color: $checkedConvert('color', (v) => v as String),
          icon: $checkedConvert('icon', (v) => v as String),
          saturates: $checkedConvert(
            'saturates',
            (v) => (v as num?)?.toDouble(),
          ),
          sugars: $checkedConvert('sugars', (v) => (v as num?)?.toDouble()),
          salt: $checkedConvert('salt', (v) => (v as num?)?.toDouble()),
          foodGroup: $checkedConvert('food_group', (v) => v as String?),
          sold: $checkedConvert(
            'sold',
            (v) =>
                v == null ? null : SoldDto.fromJson(v as Map<String, dynamic>),
          ),
          isApproximate: $checkedConvert(
            'is_approximate',
            (v) => v as bool? ?? false,
          ),
          allergens: $checkedConvert(
            'allergens',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          mayContain: $checkedConvert(
            'may_contain',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'gramsPerUnit': 'grams_per_unit',
        'caloriesPer100g': 'calories_per_100g',
        'foodGroup': 'food_group',
        'isApproximate': 'is_approximate',
        'mayContain': 'may_contain',
      },
    );

Map<String, dynamic> _$IngredientDtoToJson(_IngredientDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'unit': instance.unit,
      'grams_per_unit': instance.gramsPerUnit,
      'calories_per_100g': instance.caloriesPer100g,
      'protein': instance.protein,
      'carbs': instance.carbs,
      'fat': instance.fat,
      'fiber': instance.fiber,
      'color': instance.color,
      'icon': instance.icon,
      'saturates': instance.saturates,
      'sugars': instance.sugars,
      'salt': instance.salt,
      'food_group': instance.foodGroup,
      'sold': instance.sold,
      'is_approximate': instance.isApproximate,
      'allergens': instance.allergens,
      'may_contain': instance.mayContain,
    };
