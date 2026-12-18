import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';

/// The photo cards of the picked category, one under the other, or a short
/// note when it has no recipes.
class RecipeCardColumn extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onOpen,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;

  @override
  Widget build(BuildContext context) {
    final recipes = state.shown;
    if (recipes.isEmpty) {
      return Text(
        AppLocalizations.of(context).discoverNoRecipes,
        style: AppTypography.body,
      );
    }

    final isKitchens = state.category == .kitchens;
    final kitchenId = isKitchens ? state.selectedKitchenId : null;

    // A new key builds new cards, so their entrance plays again. The old
    // cards leave at once: a dish can be in two categories, and two photos
    // with the same Hero tag on one screen would break the flight.
    return Column(
      key: ValueKey((state.category, kitchenId)),
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        for (final (index, recipe) in recipes.indexed)
          RecipePhotoCard(
            recipe: recipe,
            kitchen: state.kitchenOf(recipe),
            languageCode: languageCode,
            height: isKitchens
                ? DiscoverLayout.kitchenCardHeight
                : DiscoverLayout.cardHeight,
            index: index,
            onTap: () => onOpen(recipe),
          ),
      ],
    );
  }
}
