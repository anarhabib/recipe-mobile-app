import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

part 'own_meal_summary.freezed.dart';

/// An own meal with its ingredients found and its numbers worked out, ready
/// to show. `OwnMealCalculator.summarize` makes it.
@freezed
abstract class OwnMealSummary with _$OwnMealSummary {
  const factory({
    required OwnMeal meal,

    /// The lines whose ingredient is known, in the meal's order.
    required List<RecipeIngredient> lines,

    /// For one serving.
    required Nutrition perServing,

    /// For all the servings together.
    required Nutrition total,

    /// True when one of [lines] has a similar food's numbers, or a photo
    /// gave the amounts, so the numbers are shown with ≈.
    required bool isApproximate,

    /// The tints of the heaviest ingredients first, for the place of the
    /// photo, as ARGB.
    required List<int> colors,

    /// The heaviest ingredient's icon, or null for an empty meal.
    IngredientIcon? icon,
  }) = _OwnMealSummary;
}
