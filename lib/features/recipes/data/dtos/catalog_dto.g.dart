// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogDto _$CatalogDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CatalogDto', json, ($checkedConvert) {
      final val = _CatalogDto(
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
        version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$CatalogDtoToJson(_CatalogDto instance) =>
    <String, dynamic>{
      'kitchens': instance.kitchens,
      'ingredients': instance.ingredients,
      'recipes': instance.recipes,
      'version': instance.version,
    };
