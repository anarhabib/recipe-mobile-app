import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/serving_scaler.dart';

part 'recipe_detail_state.freezed.dart';

/// What Recipe detail shows: the recipe, how many people it is cooked for,
/// which ingredients are already at home, and whether the rest went to the
/// basket and the dish to the diary.
@freezed
abstract class RecipeDetailState with _$RecipeDetailState {
  const factory({
    required Recipe recipe,
    required Kitchen kitchen,
    required int servings,

    /// Ingredient ids ticked as "at home".
    @Default(<String>{}) Set<String> haveIds,

    /// Ingredient ids the user keeps in the pantry, for every recipe.
    @Default(<String>{}) Set<String> pantryIds,
    @Default(false) bool inBasket,

    /// Whether the dish was logged since this screen opened.
    @Default(false) bool inDiary,

    /// Whether the last servings change went up, so numbers swap upward.
    @Default(true) bool servingsRose,
  }) = _RecipeDetailState;

  const new _();

  bool get canAddServing => servings < ServingScaler.maxServings;

  bool get canRemoveServing => servings > ServingScaler.minServings;

  bool has(RecipeIngredient line) => haveIds.contains(line.ingredient.id);

  /// How many ingredients are not at home and would go to the basket.
  int get missingCount => missing.length;

  /// What would go to the basket: everything that is not at home and can be
  /// bought.
  List<RecipeIngredient> get missing {
    return [
      for (final line in recipe.ingredients)
        if (!has(line) && line.ingredient.isShoppable) line,
    ];
  }

  /// The ticked ingredients the pantry doesn't know yet, which the screen
  /// offers to keep there.
  Set<String> get newAtHomeIds => haveIds.difference(pantryIds);

  /// The amount of [line] for [servings], rounded for the cook.
  double amountOf(RecipeIngredient line) {
    return ServingScaler.scaledAmount(
      line.amount,
      line.ingredient.unit,
      from: recipe.servings,
      to: servings,
    );
  }
}
