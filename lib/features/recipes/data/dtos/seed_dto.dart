import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:mise/features/recipes/data/dtos/kitchen_dto.dart';
import 'package:mise/features/recipes/data/dtos/recipe_dto.dart';

part 'seed_dto.freezed.dart';
part 'seed_dto.g.dart';

/// The whole of `assets/seed/recipes.json`. Its shape is described in
/// `assets/seed/README.md`.
@freezed
abstract class SeedDto with _$SeedDto {
  const factory({
    required int version,
    required List<KitchenDto> kitchens,
    required List<IngredientDto> ingredients,
    required List<RecipeDto> recipes,
  }) = _SeedDto;

  factory fromJson(Map<String, Object?> json) => _$SeedDtoFromJson(json);
}
