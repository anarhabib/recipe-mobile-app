import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_credit.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe_source.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

part 'recipe.freezed.dart';

/// A dish, with everything needed to show it.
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

    /// In cooking order. Empty until it is cooked: the steps are loaded with
    /// `RecipeRepository.recipeSteps`.
    @Default(<RecipeStep>[]) List<RecipeStep> steps,

    /// The photo's file name, such as `shah-plov.jpg?v=2`. The version grows
    /// when the photo is replaced, so the app loads the new one at once.
    String? image,

    /// True for a recipe that was published without a photo, which gets our
    /// own drawing. Not for a user's own recipe.
    @Default(false) bool hasNoPhoto,

    /// Null for the recipes that came with the app.
    RecipeCredit? credit,

    /// Who the dish comes from. Null for our own recipes.
    RecipeSource? source,
  }) = _Recipe;

  const new _();

  /// True when one of the ingredients has a similar food's numbers, so the
  /// dish's own are shown with ≈.
  bool get isApproximate =>
      ingredients.any((line) => line.ingredient.isApproximate);

  /// [image] without its version, as the photo credits know it.
  String? get photoFile => image?.split('?').first;
}
