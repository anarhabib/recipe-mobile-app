import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/kitchen_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_dto.dart';

part 'catalog_dto.freezed.dart';
part 'catalog_dto.g.dart';

/// Every kitchen, ingredient and recipe, as the server sends them. `version`
/// is the server's catalog version. The seed file
/// `assets/seed/recipes.json` has the same shape, with the steps too.
@freezed
abstract class CatalogDto with _$CatalogDto {
  const factory({
    required List<KitchenDto> kitchens,
    required List<IngredientDto> ingredients,
    required List<RecipeDto> recipes,
    int? version,
  }) = _CatalogDto;

  factory fromJson(Map<String, Object?> json) => _$CatalogDtoFromJson(json);
}
