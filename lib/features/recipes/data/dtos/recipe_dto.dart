import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/core/utils/hex_color.dart';
import 'package:nush/features/recipes/data/dtos/recipe_credit_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_step_dto.dart';
import 'package:nush/features/recipes/domain/entities/allergen.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_source.dart';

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
    RecipeCreditDto? credit,
    String? creditName,
    String? creditUrl,
    String? creditCovers,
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
      diets: _checkedDiets(ingredientsById),
      plateColors: [for (final hex in plateColors) parseHexColor(hex)],
      ingredients: [
        for (final line in ingredients) line.toEntity(ingredientsById),
      ],
      steps: [for (final step in steps) step.toEntity()],
      image: _image(),
      hasNoPhoto: image == null,
      credit: credit?.toEntity(),
      source: _source(),
    );
  }

  // Gluten-free is worked out from the ingredients, never taken from the tag
  // written by hand: one that only may have gluten is enough to lose it.
  Set<Diet> _checkedDiets(Map<String, Ingredient> ingredientsById) {
    final used = [
      for (final line in ingredients) ingredientsById[line.ingredientId],
    ];
    final hasNoGluten = used.every(
      (it) =>
          it?.allergens != null &&
          !it!.allergens!.contains(Allergen.gluten) &&
          !it.mayContain.contains(Allergen.gluten),
    );

    return {
      for (final code in diets)
        if (_diet(code) != Diet.glutenFree) _diet(code),
      if (hasNoGluten) Diet.glutenFree,
    };
  }

  String? _image() {
    final version = photoVersion;

    return image == null || version == null ? image : '$image?v=$version';
  }

  // All three or none: the database checks the same.
  RecipeSource? _source() {
    final name = creditName;
    if (name == null) return null;

    final url = Uri.tryParse(creditUrl ?? '');
    final covers = SourceCovers.fromCode(creditCovers);
    if (url == null || !url.isScheme('https') || covers == null) {
      throw FormatException('Unknown source in recipe $id', creditUrl);
    }

    return RecipeSource(name: name, url: url, covers: covers);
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
