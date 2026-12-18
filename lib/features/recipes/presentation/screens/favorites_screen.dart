import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_list_page.dart';

/// The saved recipes, newest first. The heart on Recipe detail removes one.
class FavoritesScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final ids = ref.watch(favoriteRecipesProvider);

    return RecipeListPage(
      titleOf: (_) => texts.favorites,
      recipesOf: (state) {
        final byId = {for (final recipe in state.recipes) recipe.id: recipe};

        return [for (final id in ids) ?byId[id]];
      },
      emptyText: texts.favoritesEmpty,
      backTo: AppRoute.profile,
    );
  }
}
