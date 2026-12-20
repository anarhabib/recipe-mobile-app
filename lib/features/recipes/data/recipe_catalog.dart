import 'package:mise/features/recipes/data/dtos/catalog_dto.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// Everything the app knows about recipes, kept in memory while it runs.
class RecipeCatalog {
  const new({
    required this.kitchens,
    required this.ingredients,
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

    return RecipeCatalog(
      version: dto.version,
      kitchens: List.unmodifiable([
        for (final kitchen in dto.kitchens) kitchen.toEntity(),
      ]),
      ingredients: List.unmodifiable(ingredientsById.values),
      recipes: List.unmodifiable([
        for (final recipe in dto.recipes) recipe.toEntity(ingredientsById),
      ]),
    );
  }

  /// The server's number for this state of the recipes. Null when unknown.
  final int? version;
  final List<Kitchen> kitchens;
  final List<Ingredient> ingredients;
  final List<Recipe> recipes;
}
