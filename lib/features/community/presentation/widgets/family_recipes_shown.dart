import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/features/community/data/my_family.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/presentation/open_recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_card_column.dart';

/// The recipes only the family sees, or how to add the first one.
class FamilyRecipesShown extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final recipes = ref.watch(familyRecipesProvider).value;
    final favoriteIds = ref.watch(favoriteRecipesProvider);
    if (recipes == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        RiseIn(order: 3, child: SectionTitle(texts.authorRecipesTitle)),
        if (recipes.isEmpty)
          RiseIn(
            order: 4,
            child: Text(texts.familyNoRecipes, style: AppTypography.body),
          )
        else
          RecipeCardColumn(
            recipes: recipes,
            kitchenOf: (_) => null,
            missingOf: (_) => null,
            isFavorite: (recipe) => favoriteIds.contains(recipe.id),
            onFavorite: (recipe) =>
                ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
            languageCode: ref.watch(appLocaleProvider).languageCode,
            onOpen: (recipe) => unawaited(openRecipe(context, recipe)),
          ),
      ],
    );
  }
}
