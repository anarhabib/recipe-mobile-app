import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_back_button.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/open_recipe.dart';
import 'package:mise/features/recipes/presentation/providers/discover_controller.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_column.dart';

/// A page above the tabs with a title and a list of recipe cards.
class RecipeListPage extends ConsumerWidget {
  const new({
    required this.titleOf,
    required this.recipesOf,
    required this.emptyText,
    required this.backTo,
    this.missingOf,
    super.key,
  });

  /// Gets null while the recipes load.
  final String Function(DiscoverState? state) titleOf;
  final List<Recipe> Function(DiscoverState state) recipesOf;

  /// Shown instead of the cards when there are none.
  final String emptyText;

  /// Where Back goes when the page was opened from a link.
  final AppRoute backTo;

  /// How many ingredients are not at home, for cards that say it.
  final int? Function(DiscoverState state, Recipe recipe)? missingOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discover = ref.watch(discoverControllerProvider);
    final favoriteIds = ref.watch(favoriteRecipesProvider);

    return LightPage(
      children: [
        _Header(
          title: titleOf(discover.value),
          onBack: () =>
              context.canPop() ? context.pop() : context.goNamed(backTo.name),
        ),
        discover.when(
          data: (state) {
            final recipes = recipesOf(state);
            if (recipes.isEmpty) {
              return Text(emptyText, style: AppTypography.body);
            }

            return RecipeCardColumn(
              recipes: recipes,
              kitchenOf: state.kitchenOf,
              missingOf: (recipe) => missingOf?.call(state, recipe),
              isFavorite: (recipe) => favoriteIds.contains(recipe.id),
              languageCode: ref.watch(appLocaleProvider).languageCode,
              onOpen: (recipe) => unawaited(openRecipe(context, recipe)),
            );
          },
          loading: () => const DiscoverLoading(),
          error: (_, _) => DiscoverError(
            onRetry: () => ref.invalidate(discoverControllerProvider),
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const new({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        GlassBackButton(onTap: onBack),
        Semantics(header: true, child: Text(title, style: AppTypography.h1)),
      ],
    );
  }
}
