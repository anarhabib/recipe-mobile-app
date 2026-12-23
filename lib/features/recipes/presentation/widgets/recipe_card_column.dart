import 'package:flutter/widgets.dart';
import 'package:nush/core/widgets/even_grid.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/pantry_gap.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';

/// Every recipe of a list, such as a category, as photo cards: one under
/// the other on a phone, and two or three side by side on a wide screen.
class RecipeCardColumn extends StatelessWidget {
  const new({
    required this.recipes,
    required this.kitchenOf,
    required this.missingOf,
    required this.isFavorite,
    required this.onFavorite,
    required this.languageCode,
    required this.onOpen,
    super.key,
  });

  final List<Recipe> recipes;
  final Kitchen? Function(Recipe recipe) kitchenOf;

  /// What is not at home, or null to not say it.
  final PantryGap? Function(Recipe recipe) missingOf;
  final bool Function(Recipe recipe) isFavorite;

  /// Adds a recipe to the favorites, or removes it.
  final ValueChanged<Recipe> onFavorite;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => EvenGrid(
        columns: DiscoverLayout.columnsFor(constraints.maxWidth),
        children: [
          for (final (index, recipe) in recipes.indexed)
            RecipePhotoCard(
              key: ValueKey(recipe.id),
              recipe: recipe,
              kitchen: kitchenOf(recipe),
              missing: missingOf(recipe),
              languageCode: languageCode,
              height: DiscoverLayout.cardHeight,
              index: index,
              isFavorite: isFavorite(recipe),
              onFavorite: () => onFavorite(recipe),
              onTap: () => onOpen(recipe),
            ),
        ],
      ),
    );
  }
}
