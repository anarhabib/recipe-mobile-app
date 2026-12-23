import 'package:go_router/go_router.dart';
import 'package:mise/app/router/page_above.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/app/router/stacked_page.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/presentation/screens/own_recipe_screen.dart';
import 'package:mise/features/own_recipes/presentation/screens/own_recipes_screen.dart';

/// The user's own recipes, and the form that writes or changes one.
final List<RouteBase> ownRecipePages = [
  pageAbove(AppRoute.ownRecipes, const OwnRecipesScreen()),
  GoRoute(
    path: AppRoute.ownRecipe.path,
    name: AppRoute.ownRecipe.name,
    pageBuilder: (context, state) => stackedPage(
      context,
      state,
      OwnRecipeScreen(
        recipeId: state.uri.queryParameters[AppRoute.ownRecipeId],
        remix: switch (state.extra) {
          final OwnRecipe remix => remix,
          _ => null,
        },
      ),
    ),
  ),
];
