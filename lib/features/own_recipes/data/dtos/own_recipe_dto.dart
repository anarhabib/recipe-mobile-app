import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/data/dtos/own_meal_line_dto.dart';
import 'package:mise/features/own_recipes/data/dtos/own_step_dto.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:mise/features/recipes/domain/entities/difficulty.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';

part 'own_recipe_dto.freezed.dart';
part 'own_recipe_dto.g.dart';

/// One of the user's recipes as JSON stores it. Its keys are the columns of
/// the account's table `own_recipes`.
@freezed
abstract class OwnRecipeDto with _$OwnRecipeDto {
  const factory({
    required String id,
    required String name,
    required String? photo,
    required String kitchenId,
    required String? category,
    required String difficulty,
    required int timeMinutes,
    required int servings,
    required List<OwnMealLineDto> lines,
    required List<OwnStepDto> steps,
    required bool isHidden,

    /// Recipes saved before there was a choice are private.
    @Default('private') String visibility,

    /// The id of the recipe a remix was made from, and its author's name.
    String? remixOf,
    String? remixHandle,
  }) = _OwnRecipeDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnRecipeDtoFromJson(json);

  factory fromEntity(OwnRecipe recipe) {
    return OwnRecipeDto(
      id: recipe.id,
      name: recipe.name,
      photo: recipe.photo,
      kitchenId: recipe.kitchenId,
      category: recipe.category?.code,
      difficulty: recipe.difficulty.code,
      timeMinutes: recipe.timeMinutes,
      servings: recipe.servings,
      lines: [for (final line in recipe.lines) OwnMealLineDto.fromEntity(line)],
      steps: [for (final step in recipe.steps) OwnStepDto.fromEntity(step)],
      isHidden: recipe.isHidden,
      visibility: recipe.audience.code,
      remixOf: recipe.remixOf?.recipeId,
      remixHandle: recipe.remixOf?.handle,
    );
  }

  /// A category or difficulty from a newer app is left out, and the recipe
  /// still opens.
  OwnRecipe toEntity() {
    final category = this.category;
    final remixOf = this.remixOf;

    return OwnRecipe(
      id: id,
      name: name,
      photo: photo,
      kitchenId: kitchenId,
      category: category == null ? null : RecipeCategory.fromCode(category),
      difficulty: Difficulty.fromCode(difficulty) ?? Difficulty.easy,
      timeMinutes: timeMinutes,
      servings: servings,
      lines: [for (final line in lines) line.toEntity()],
      steps: [for (final step in steps) step.toEntity()],
      isHidden: isHidden,
      audience: RecipeAudience.fromCode(visibility),
      remixOf: remixOf == null
          ? null
          : RemixSource(recipeId: remixOf, handle: remixHandle),
    );
  }
}
