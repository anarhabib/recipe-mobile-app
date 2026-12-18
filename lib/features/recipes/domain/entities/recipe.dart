import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/difficulty.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe_step.dart';

part 'recipe.freezed.dart';

/// A dish, with everything needed to show and cook it.
@freezed
abstract class Recipe with _$Recipe {
  const factory({
    required String id,
    required String kitchenId,

    /// The kinds of dish it is, such as a bowl. Fit is not stored here.
    required Set<RecipeCategory> categories,
    required LocalizedText title,
    required int timeMinutes,
    required Difficulty difficulty,

    /// How many people the ingredient amounts feed.
    required int servings,
    required Set<Diet> diets,

    /// The colors of the drawn plate, as ARGB (`0xFFRRGGBB`).
    required List<int> plateColors,
    required List<RecipeIngredient> ingredients,

    /// In cooking order.
    required List<RecipeStep> steps,
    String? image,
  }) = _Recipe;
}
