import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

part 'ingredient.freezed.dart';

/// Something a recipe uses, such as basmati rice.
@freezed
abstract class Ingredient with _$Ingredient {
  const factory({
    required String id,
    required LocalizedText name,
    required IngredientUnit unit,

    /// How many grams one [unit] weighs: 50 for a sheet of lavash, 1 when
    /// the unit is grams. Nutrition needs grams.
    required double gramsPerUnit,

    /// Energy and nutrients in 100 g.
    required Nutrition nutritionPer100g,

    /// The tint behind the ingredient's icon, as ARGB (`0xFFRRGGBB`).
    required int color,
    required IngredientIcon icon,

    /// For `HealthyCheck`. Null when it isn't known.
    HealthFacts? healthPer100g,

    /// How a market sells it. Null when no real pack size is known yet.
    SoldAs? sold,

    /// True when USDA doesn't have it and its numbers are a similar food's,
    /// so every number made from it is shown with ≈.
    @Default(false) bool isApproximate,

    /// The allergens it always has. Null when nobody has looked, which is
    /// never the same as none.
    Set<Allergen>? allergens,

    /// The allergens that only some brands of it have.
    @Default(<Allergen>{}) Set<Allergen> mayContain,
  }) = _Ingredient;

  const new _();

  /// Whether it can go into the basket. Only tap water can't.
  bool get isShoppable => sold is! NeverSold;
}
