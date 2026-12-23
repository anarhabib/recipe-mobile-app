import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/own_recipes/domain/services/remix_maker.dart';
import 'package:mise/features/own_recipes/presentation/say_about_recipe.dart';

/// Opens the recipe form filled with the recipe with [recipeId]. Nothing is
/// saved until the user saves it. A toast says when it can't be loaded.
Future<void> openRemix(
  BuildContext context,
  WidgetRef ref,
  String recipeId,
) async {
  final recipes = ref.read(recipesWithOwnProvider);
  final found = await (
    recipes.recipeById(recipeId),
    recipes.recipeSteps(recipeId),
  ).wait;
  if (!context.mounted) return;

  if (found case (Ok(value: final recipe), Ok(value: final steps))) {
    final remix = RemixMaker.remixOf(
      recipe,
      blank: ref
          .read(ownRecipesProvider.notifier)
          .start(kitchenId: recipe.kitchenId),
      steps: steps,
      languageCode: ref.read(appLocaleProvider).languageCode,
      handle: ref.read(friendPostProvider(recipeId))?.handle,
    );

    await context.pushNamed(AppRoute.ownRecipe.name, extra: remix);
  } else {
    sayRemixFailed(context);
  }
}
