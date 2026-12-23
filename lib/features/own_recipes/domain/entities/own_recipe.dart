import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/own_recipes/domain/entities/own_step.dart';
import 'package:nush/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:nush/features/own_recipes/domain/entities/remix_source.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';

part 'own_recipe.freezed.dart';

/// A recipe the user wrote. Its calories are never
/// typed in: they come from the ingredients.
@freezed
abstract class OwnRecipe with _$OwnRecipe {
  const factory({
    /// Made on the phone when the recipe is started.
    required String id,

    /// As the user typed it, in their own language.
    required String name,
    required String kitchenId,

    /// The file name of the user's photo, or null without one.
    String? photo,
    RecipeCategory? category,
    @Default(Difficulty.easy) Difficulty difficulty,
    @Default(30) int timeMinutes,

    /// How many servings [lines] make.
    @Default(2) int servings,
    @Default(<OwnMealLine>[]) List<OwnMealLine> lines,

    /// In cooking order.
    @Default(<OwnStep>[]) List<OwnStep> steps,

    /// Who else can see it.
    @Default(RecipeAudience.onlyMe) RecipeAudience audience,

    /// The recipe it was made from, or null when the user began it empty.
    RemixSource? remixOf,

    /// Deleted by the user. It stays, so the days it was eaten keep their
    /// numbers.
    @Default(false) bool isHidden,
  }) = _OwnRecipe;

  const new _();

  /// This recipe's id among all recipes, such as `my:k3x9`.
  String get recipeId => '${UserRecipeId.ownPrefix}$id';

  /// The [id] behind a [recipeId], or null for one of the app's recipes.
  static String? idIn(String recipeId) {
    return recipeId.startsWith(UserRecipeId.ownPrefix)
        ? recipeId.substring(UserRecipeId.ownPrefix.length)
        : null;
  }

  /// Whether it can be cooked: it has a name, an ingredient and a step.
  /// Until then it is a draft.
  bool get isComplete =>
      name.trim().isNotEmpty && lines.isNotEmpty && steps.isNotEmpty;

  bool get isShared => audience != RecipeAudience.onlyMe;

  /// Whether others can see it now: finished, and with a photo.
  bool get isPublished => isShared && isComplete && photo != null && !isHidden;

  /// Whether [others] can see it now.
  bool isPublishedFor(RecipeAudience others) =>
      isPublished && audience == others;

  /// Whether there is nothing in it worth keeping.
  bool get isEmpty =>
      name.trim().isEmpty && lines.isEmpty && steps.isEmpty && photo == null;

  /// Its ingredients as an own meal, which is added up and changed the same
  /// way.
  OwnMeal get asMeal =>
      OwnMeal(id: id, name: name, servings: servings, lines: lines);
}
