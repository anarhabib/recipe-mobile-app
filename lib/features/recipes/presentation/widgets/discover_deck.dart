import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/features/community/presentation/widgets/friends_deck_empty.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/data/swipe_learned.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/swipe_choice.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/goals_deck_empty.dart';
import 'package:nush/features/recipes/presentation/widgets/pantry_deck_empty.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_deck.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';

/// The picked category's recipes as a deck to swipe, or a short note when it
/// has none. Swiping to the right saves the recipe.
class DiscoverDeck extends ConsumerWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onOpen,
    required this.section,
    this.height = SwipeLayout.cardHeight,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;

  /// The button that opens the sections. It stays without a deck too.
  final Widget section;

  /// How tall a card is.
  final double height;

  Widget _emptyNote(BuildContext context) {
    return switch (state.category) {
      .pantry => PantryDeckEmpty(
        hasPantry: state.pantryIds.isNotEmpty,
        hasAlmostReady: state.almostReady.isNotEmpty,
        onChoose: () => unawaited(context.pushNamed(AppRoute.pantry.name)),
      ),
      .friends => const FriendsDeckEmpty(),
      .goals => GoalsDeckEmpty(left: state.left),
      _ => EmptyNote(
        icon: Icons.restaurant_rounded,
        text: AppLocalizations.of(context).discoverNoRecipes,
      ),
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = state.shown;
    if (recipes.isEmpty) {
      return Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap16,
        children: [
          _emptyNote(context),
          Center(child: section),
        ],
      );
    }

    final favoriteIds = ref.watch(favoriteRecipesProvider);
    final favorites = ref.read(favoriteRecipesProvider.notifier);

    return SwipeDeck(
      // A new key starts a new deck. The old cards leave at once: a dish can
      // be in two categories, and two photos with the same Hero tag on one
      // screen would break the flight. The ids are there for the pantry: when
      // it changes, the closest recipes come first again.
      key: ValueKey((
        state.category,
        state.selectedKitchenId,
        recipes.map((recipe) => recipe.id).join(' '),
      )),
      recipes: recipes,
      middle: section,
      isFavorite: (recipe) => favoriteIds.contains(recipe.id),
      showNudge: !ref.read(swipeLearnedProvider),
      onSwiped: (recipe, choice) {
        if (choice == SwipeChoice.favorite) favorites.add(recipe.id);
      },
      onDragged: () => ref.read(swipeLearnedProvider.notifier).countSwipe(),
      onUnfavorite: (recipe) => favorites.toggle(recipe.id),
      cardBuilder: (recipe, depth) => RecipePhotoCard(
        recipe: recipe,
        kitchen: state.kitchenOf(recipe),
        missing: state.missingOf(recipe),
        languageCode: languageCode,
        height: height,
        index: depth,
        onTap: () => onOpen(recipe),
      ),
    );
  }
}
