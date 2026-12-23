import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

part 'recipe_ingredient.freezed.dart';

/// One line of a recipe's ingredient list: an ingredient and how much of it.
@freezed
abstract class RecipeIngredient with _$RecipeIngredient {
  const factory({
    required Ingredient ingredient,

    /// In the ingredient's unit, for the recipe's servings.
    required double amount,
  }) = _RecipeIngredient;
}
