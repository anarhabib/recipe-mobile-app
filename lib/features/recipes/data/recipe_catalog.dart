import 'package:nush/features/recipes/data/dtos/catalog_dto.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Everything the app knows about recipes, kept in memory while it runs.
class RecipeCatalog {
  const new({
    required this.kitchens,
    required this.ingredients,
    required this.allIngredients,
    required this.recipes,
    this.version,
  });

  /// Throws a [FormatException] or `CheckedFromJsonException` for a wrong
  /// shape, an unknown code, or a recipe with an unknown ingredient.
  factory fromJson(Map<String, Object?> json) {
    final dto = CatalogDto.fromJson(json);
    final ingredientsById = {
      for (final ingredient in dto.ingredients)
        ingredient.id: ingredient.toEntity(),
    };

    final recipes = [
      for (final recipe in dto.recipes) recipe.toEntity(ingredientsById),
    ];
    final usedIds = {
      for (final recipe in recipes)
        for (final line in recipe.ingredients) line.ingredient.id,
    };

    return RecipeCatalog(
      version: dto.version,
      kitchens: List.unmodifiable([
        for (final kitchen in dto.kitchens) kitchen.toEntity(),
      ]),
      ingredients: List.unmodifiable([
        for (final ingredient in ingredientsById.values)
          if (usedIds.contains(ingredient.id)) ingredient,
      ]),
      allIngredients: List.unmodifiable(ingredientsById.values),
      recipes: List.unmodifiable(recipes),
    );
  }

  /// The server's number for this state of the recipes. Null when unknown.
  final int? version;
  final List<Kitchen> kitchens;

  /// Only the ingredients that recipes use, in the order of the data. My
  /// pantry shows these (Anar, 2026-12-20).
  final List<Ingredient> ingredients;

  /// Every ingredient, for the users' own meals.
  final List<Ingredient> allIngredients;
  final List<Recipe> recipes;
}
