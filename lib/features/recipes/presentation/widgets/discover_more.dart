import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/widgets/even_grid.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/category_title.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';

/// Next to the deck on a wide screen: more recipes of the category, as tall
/// together as the deck.
class DiscoverMore extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.height,
    required this.onOpen,
    required this.onSeeAll,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;

  /// Of the deck, which the cards share.
  final double height;
  final ValueChanged<Recipe> onOpen;
  final VoidCallback? onSeeAll;

  /// The recipes the deck doesn't show yet. A small category repeats some,
  /// but never the deck's top card.
  static List<Recipe> pick(List<Recipe> recipes, int count) {
    final start = (recipes.length - count).clamp(1, SwipeLayout.shownCards);

    return recipes.skip(start).take(count).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        RiseIn(
          order: 2,
          child: CategoryTitle(
            title: AppLocalizations.of(context).discoverMore,
            onSeeAll: onSeeAll,
          ),
        ),
        // The deck may show the same dish later, and two photos with one
        // Hero tag on a screen would break the flight.
        HeroMode(
          enabled: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // One card alone takes the pane's width.
              final isWide =
                  constraints.maxWidth >= DiscoverLayout.moreTwoColumnsFrom;

              return _Cards(
                state: state,
                languageCode: languageCode,
                height: height,
                columns: isWide && state.shown.length > 2 ? 2 : 1,
                onOpen: onOpen,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Cards extends ConsumerWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.height,
    required this.columns,
    required this.onOpen,
  });

  final DiscoverState state;
  final String languageCode;
  final double height;
  final int columns;
  final ValueChanged<Recipe> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteIds = ref.watch(favoriteRecipesProvider);
    final recipes = DiscoverMore.pick(
      state.shown,
      columns * DiscoverLayout.moreRows,
    );
    final rows = (recipes.length / columns).ceil();
    const gap = AppLayout.gridGap;
    // One row alone is not stretched over the whole height.
    final cardHeight = min(
      (height - gap * (rows - 1)) / rows,
      SwipeLayout.wideCardMax / DiscoverLayout.moreRows,
    );

    return EvenGrid(
      columns: columns,
      children: [
        for (final (index, recipe) in recipes.indexed)
          RecipePhotoCard(
            key: ValueKey(recipe.id),
            recipe: recipe,
            kitchen: state.kitchenOf(recipe),
            missing: state.missingOf(recipe),
            languageCode: languageCode,
            height: cardHeight,
            index: index,
            isFavorite: favoriteIds.contains(recipe.id),
            onFavorite: () =>
                ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
            onTap: () => onOpen(recipe),
          ),
      ],
    );
  }
}
