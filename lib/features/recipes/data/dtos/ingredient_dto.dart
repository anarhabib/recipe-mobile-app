import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/core/utils/hex_color.dart';
import 'package:mise/features/recipes/data/dtos/sold_dto.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

part 'ingredient_dto.freezed.dart';
part 'ingredient_dto.g.dart';

/// An ingredient exactly as the JSON stores it: nutrition per 100 g in flat
/// fields, the unit as a code and the color as `#RRGGBB`.
@freezed
abstract class IngredientDto with _$IngredientDto {
  const factory({
    required String id,
    required LocalizedText name,
    required String unit,
    required double gramsPerUnit,
    @JsonKey(name: 'calories_per_100g') required double caloriesPer100g,
    required double protein,
    required double carbs,
    required double fat,
    required double fiber,
    required String color,
    required String icon,
    SoldDto? sold,
  }) = _IngredientDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$IngredientDtoFromJson(json);

  /// Throws a [FormatException] for an unknown unit, icon or way of
  /// selling, or a bad color.
  Ingredient toEntity() {
    final knownUnit = IngredientUnit.fromCode(unit);
    if (knownUnit == null) {
      throw FormatException('Unknown unit in ingredient $id', unit);
    }

    final knownIcon = IngredientIcon.fromCode(icon);
    if (knownIcon == null) {
      throw FormatException('Unknown icon in ingredient $id', icon);
    }

    return Ingredient(
      id: id,
      name: name,
      unit: knownUnit,
      gramsPerUnit: gramsPerUnit,
      nutritionPer100g: Nutrition(
        calories: caloriesPer100g,
        protein: protein,
        carbs: carbs,
        fat: fat,
        fiber: fiber,
      ),
      color: parseHexColor(color),
      icon: knownIcon,
      sold: sold?.toEntity(),
    );
  }
}
