import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/core/utils/hex_color.dart';
import 'package:nush/features/recipes/data/dtos/recipe_ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_step_dto.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';

part 'recipe_dto.freezed.dart';
part 'recipe_dto.g.dart';

/// A recipe exactly as the JSON stores it, with its ingredient lines
/// nested inside. The server sends the steps separately.
@freezed
abstract class RecipeDto with _$RecipeDto {
  const factory({
    required String id,
    required String kitchenId,
    required List<String> categories,
    required LocalizedText title,
    required int timeMinutes,
    required String difficulty,
    required int servings,
    required List<String> diets,
    required List<String> plateColors,
    required List<RecipeIngredientDto> ingredients,
    @Default(<RecipeStepDto>[]) List<RecipeStepDto> steps,
    String? image,
    int? photoVersion,
  }) = _RecipeDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$RecipeDtoFromJson(json);

  /// Throws a [FormatException] for an unknown code, ingredient or color.
  Recipe toEntity(Map<String, Ingredient> ingredientsById) {
    return Recipe(
      id: id,
      kitchenId: kitchenId,
      categories: {for (final code in categories) _category(code)},
      title: title,
      timeMinutes: timeMinutes,
      difficulty: _difficulty(),
      servings: servings,
      diets: {for (final code in diets) _diet(code)},
      plateColors: [for (final hex in plateColors) parseHexColor(hex)],
      ingredients: [
        for (final line in ingredients) line.toEntity(ingredientsById),
      ],
      steps: [for (final step in steps) step.toEntity()],
      image: _image(),
    );
  }

  String? _image() {
    final version = photoVersion;

    return image == null || version == null ? image : '$image?v=$version';
  }

  Difficulty _difficulty() {
    final known = Difficulty.fromCode(difficulty);
    if (known == null) {
      throw FormatException('Unknown difficulty in recipe $id', difficulty);
    }

    return known;
  }

  RecipeCategory _category(String code) {
    final known = RecipeCategory.fromCode(code);
    if (known == null) {
      throw FormatException('Unknown category in recipe $id', code);
    }

    return known;
  }

  Diet _diet(String code) {
    final known = Diet.fromCode(code);
    if (known == null) {
      throw FormatException('Unknown diet in recipe $id', code);
    }

    return known;
  }
}
