import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/own_recipes/data/own_recipe_cards.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_list_page.dart';

/// The saved recipes, newest first.
///
/// One that loses its heart here stays on the page until it is closed, so a
/// tap by mistake can be taken back.
class FavoritesScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  late final List<String> _ids;

  @override
  void initState() {
    super.initState();
    _ids = ref.read(favoriteRecipesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final own = ref.watch(ownRecipeCardsProvider).value ?? const [];
    final friends = ref.watch(friendCardsProvider).value ?? const [];

    return RecipeListPage(
      titleOf: (_) => texts.favorites,
      recipesOf: (state) {
        final byId = {
          for (final recipe in [...state.recipes, ...own]) recipe.id: recipe,
          for (final card in friends) card.recipe.id: card.recipe,
        };

        return [for (final id in _ids) ?byId[id]];
      },
      emptyText: texts.favoritesEmpty,
      emptyIcon: Icons.favorite_border_rounded,
      emptyActionLabel: texts.basketFindRecipe,
      onEmptyAction: () => context.goNamed(AppRoute.discover.name),
      backTo: AppRoute.profile,
    );
  }
}
