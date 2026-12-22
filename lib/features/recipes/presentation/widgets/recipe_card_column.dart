import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/pantry_gap.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

/// Photo cards one under the other, such as every recipe of a category.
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
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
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
    );
  }
}
