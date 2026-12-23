import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/empty_note.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/domain/entities/pantry_gap.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/open_recipe.dart';
import 'package:nush/features/recipes/presentation/providers/discover_controller.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_error.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_card_column.dart';

/// A page above the tabs with a title and a list of recipe cards.
class RecipeListPage extends ConsumerWidget {
  const new({
    required this.titleOf,
    required this.recipesOf,
    required this.emptyText,
    required this.backTo,
    this.emptyIcon = Icons.restaurant_rounded,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.missingOf,
    this.moreTitle,
    this.moreOf,
    super.key,
  });

  /// Gets null while the recipes load.
  final String Function(DiscoverState? state) titleOf;
  final List<Recipe> Function(DiscoverState state) recipesOf;

  /// Shown instead of the cards when there are none.
  final String emptyText;
  final IconData emptyIcon;

  /// A button under [emptyText], when there is a next step.
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;

  /// Where Back goes when the page was opened from a link.
  final AppRoute backTo;

  /// What is not at home, for cards that say it.
  final PantryGap? Function(DiscoverState state, Recipe recipe)? missingOf;

  /// A second list under its own title, such as the recipes that miss an
  /// ingredient. Not there while it is empty.
  final String? moreTitle;
  final List<Recipe> Function(DiscoverState state)? moreOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discover = ref.watch(discoverControllerProvider);

    return LightPage(
      maxWidth: double.infinity,
      onBack: () =>
          context.canPop() ? context.pop() : context.goNamed(backTo.name),
      children: [
        RiseIn(
          child: Semantics(
            header: true,
            child: Text(titleOf(discover.value), style: AppTypography.h1),
          ),
        ),
        discover.when(
          data: (state) {
            final recipes = recipesOf(state);
            final more = moreOf?.call(state) ?? const [];
            final moreTitle = this.moreTitle;

            return Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap18,
              children: [
                if (recipes.isEmpty)
                  RiseIn(
                    child: EmptyNote(
                      icon: emptyIcon,
                      text: emptyText,
                      actionLabel: emptyActionLabel,
                      onAction: onEmptyAction,
                    ),
                  )
                else
                  _Cards(state: state, recipes: recipes, missingOf: missingOf),
                if (more.isNotEmpty) ...[
                  if (moreTitle != null)
                    RiseIn(order: 1, child: SectionTitle(moreTitle)),
                  _Cards(state: state, recipes: more, missingOf: missingOf),
                ],
              ],
            );
          },
          loading: () => const DiscoverLoading(),
          error: (error, _) => DiscoverError(
            error: error,
            onRetry: () => ref.invalidate(discoverControllerProvider),
          ),
        ),
      ],
    );
  }
}

/// One of the page's lists, with the favorites and the language it needs.
class _Cards extends ConsumerWidget {
  const new({
    required this.state,
    required this.recipes,
    required this.missingOf,
  });

  final DiscoverState state;
  final List<Recipe> recipes;
  final PantryGap? Function(DiscoverState state, Recipe recipe)? missingOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteIds = ref.watch(favoriteRecipesProvider);

    return RecipeCardColumn(
      recipes: recipes,
      kitchenOf: state.kitchenOf,
      missingOf: (recipe) => missingOf?.call(state, recipe),
      isFavorite: (recipe) => favoriteIds.contains(recipe.id),
      onFavorite: (recipe) =>
          ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
      languageCode: ref.watch(appLocaleProvider).languageCode,
      onOpen: (recipe) => unawaited(openRecipe(context, recipe)),
    );
  }
}
