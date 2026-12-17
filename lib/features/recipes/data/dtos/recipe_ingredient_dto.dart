import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

part 'recipe_ingredient_dto.freezed.dart';
part 'recipe_ingredient_dto.g.dart';

/// One line of a recipe's ingredient list as the JSON stores it: only the
/// ingredient's id, not the ingredient itself.
@freezed
abstract class RecipeIngredientDto with _$RecipeIngredientDto {
  const factory({required String ingredientId, required double amount}) =
      _RecipeIngredientDto;

  const new _();

  factory fromJson(Map<String, Object?> json) =>
      _$RecipeIngredientDtoFromJson(json);

  /// Finds the ingredient in [ingredientsById]. Throws a [FormatException]
  /// if it isn't there.
  RecipeIngredient toEntity(Map<String, Ingredient> ingredientsById) {
    final ingredient = ingredientsById[ingredientId];
    if (ingredient == null) {
      throw FormatException('Unknown ingredient', ingredientId);
    }

    return RecipeIngredient(ingredient: ingredient, amount: amount);
  }
}
