// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seed_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SeedDto _$SeedDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SeedDto', json, ($checkedConvert) {
      final val = _SeedDto(
        version: $checkedConvert('version', (v) => (v as num).toInt()),
        kitchens: $checkedConvert(
          'kitchens',
          (v) => (v as List<dynamic>)
              .map((e) => KitchenDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        ingredients: $checkedConvert(
          'ingredients',
          (v) => (v as List<dynamic>)
              .map((e) => IngredientDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        recipes: $checkedConvert(
          'recipes',
          (v) => (v as List<dynamic>)
              .map((e) => RecipeDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SeedDtoToJson(_SeedDto instance) => <String, dynamic>{
  'version': instance.version,
  'kitchens': instance.kitchens,
  'ingredients': instance.ingredients,
  'recipes': instance.recipes,
};
