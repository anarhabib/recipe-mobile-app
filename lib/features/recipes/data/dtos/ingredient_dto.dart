import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/core/utils/hex_color.dart';
import 'package:nush/features/recipes/data/dtos/sold_dto.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/food_group.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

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
    double? saturates,
    double? sugars,
    double? salt,
    String? foodGroup,
    SoldDto? sold,
    @Default(false) bool isApproximate,
    List<String>? allergens,
    List<String>? mayContain,
  }) = _IngredientDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$IngredientDtoFromJson(json);

  // Only together: one missing fact could hide an unhealthy dish. A group
  // that a newer server knows and this app doesn't counts as missing.
  HealthFacts? get _healthFacts {
    if ((FoodGroup.fromCode(foodGroup), saturates, sugars, salt) case (
      final group?,
      final saturates?,
      final sugars?,
      final salt?,
    )) {
      return HealthFacts(
        group: group,
        saturates: saturates,
        sugars: sugars,
        salt: salt,
      );
    }

    return null;
  }

  // A code this app doesn't know means that the data can't be read, so the
  // ingredient counts as not looked at.
  static Set<Allergen>? _allergens(List<String>? codes) {
    if (codes == null) return null;

    final known = {for (final code in codes) ?Allergen.fromCode(code)};

    return known.length == codes.toSet().length ? known : null;
  }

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

    final sure = _allergens(allergens);
    final maybe = _allergens(mayContain ?? const []);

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
      healthPer100g: _healthFacts,
      color: parseHexColor(color),
      icon: knownIcon,
      sold: sold?.toEntity(),
      isApproximate: isApproximate,
      allergens: maybe == null ? null : sure,
      mayContain: maybe ?? const {},
    );
  }
}
