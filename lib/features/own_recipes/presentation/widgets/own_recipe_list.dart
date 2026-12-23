import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/even_grid.dart';
import 'package:nush/features/community/data/hidden_content.dart';
import 'package:nush/features/community/presentation/hidden_text.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/own_recipes/data/own_recipes.dart';
import 'package:nush/features/own_recipes/data/recipes_with_own.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/services/own_recipe_maker.dart';
import 'package:nush/features/own_recipes/presentation/open_own_recipe.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_draft_card.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/open_recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';

/// The cards of the user's recipes. A finished one opens like any recipe,
/// a draft opens the form.
class OwnRecipeList extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ingredients = ref.watch(allIngredientsProvider);
    if (ingredients.hasError) {
      return Text(
        AppLocalizations.of(context).ownMealLoadFailed,
        textAlign: .center,
      );
    }

    final all = ingredients.value;
    if (all == null) return const SizedBox.shrink();

    final ingredientsById = {
      for (final ingredient in all) ingredient.id: ingredient,
    };
    final shown = [
      for (final own in ref.watch(ownRecipesProvider))
        if (!own.isHidden) own,
    ];

    return LayoutBuilder(
      builder: (context, constraints) => EvenGrid(
        columns: DiscoverLayout.columnsFor(constraints.maxWidth),
        children: [
          for (final (index, own) in shown.indexed)
            _Card(
              key: ValueKey(own.id),
              own: own,
              recipe: OwnRecipeMaker.recipeOf(own, ingredientsById),
              index: index,
            ),
        ],
      ),
    );
  }
}

class _Card extends ConsumerWidget {
  const new({
    required this.own,
    required this.recipe,
    required this.index,
    super.key,
  });

  final OwnRecipe own;
  final Recipe recipe;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    if (!own.isComplete) {
      return OwnRecipeDraftCard(
        recipe: recipe,
        index: index,
        languageCode: languageCode,
        onTap: () => unawaited(openOwnRecipe(context, own.id)),
      );
    }

    final hidden = ref.watch(hiddenContentProvider).value?[own.id];
    final kitchens = ref.watch(kitchensProvider).value ?? const <Kitchen>[];

    return RecipePhotoCard(
      recipe: recipe,
      kitchen: kitchens
          .where((kitchen) => kitchen.id == recipe.kitchenId)
          .firstOrNull,
      note: hidden == null || !own.isPublished
          ? null
          : HiddenText.short(AppLocalizations.of(context), hidden),
      languageCode: languageCode,
      height: DiscoverLayout.cardHeight,
      index: index,
      isFavorite: ref.watch(favoriteRecipesProvider).contains(recipe.id),
      onFavorite: () =>
          ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
      onTap: () => unawaited(openRecipe(context, recipe)),
    );
  }
}
