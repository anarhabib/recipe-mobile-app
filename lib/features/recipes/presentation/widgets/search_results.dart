import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/features/own_recipes/data/own_recipe_cards.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/domain/services/recipe_search.dart';
import 'package:nush/features/recipes/presentation/open_recipe.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/providers/recipe_search_controller.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_card_column.dart';
import 'package:nush/features/recipes/presentation/widgets/search_results_title.dart';

/// How many recipes were found, and their cards.
class SearchResults extends ConsumerWidget {
  const new({required this.state, required this.languageCode, super.key});

  final DiscoverState state;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final criteria = ref.watch(recipeSearchControllerProvider);
    final favoriteIds = ref.watch(favoriteRecipesProvider);
    // The user's own recipes are found first. The healthy dishes switch
    // doesn't hide them: it is about what the app offers.
    final own = ref.watch(ownRecipeCardsProvider).value ?? const [];
    final found = RecipeSearch.find(
      [...FoodSafety.offered(own, state.preferences), ...state.offered],
      criteria,
      kitchens: state.kitchens,
    );

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap6,
      children: [
        SearchResultsTitle(
          count: found.length,
          onClearFilters: criteria.hasFilters
              ? ref.read(recipeSearchControllerProvider.notifier).clearFilters
              : null,
        ),
        if (found.isEmpty)
          EmptyNote(
            icon: Icons.search_off_rounded,
            text: AppLocalizations.of(context).searchNothingFound,
          )
        else
          RecipeCardColumn(
            recipes: found,
            kitchenOf: state.kitchenOf,
            missingOf: (_) => null,
            isFavorite: (recipe) => favoriteIds.contains(recipe.id),
            onFavorite: (recipe) =>
                ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
            languageCode: languageCode,
            onOpen: (recipe) => _open(context, recipe),
          ),
      ],
    );
  }

  // Without this, the keyboard would come back together with this screen.
  void _open(BuildContext context, Recipe recipe) {
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(openRecipe(context, recipe));
  }
}
