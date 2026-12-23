import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/presentation/report_recipe.dart';
import 'package:nush/features/own_recipes/presentation/open_remix.dart';
import 'package:nush/features/recipes/domain/entities/user_recipe_id.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_menu_sheet.dart';

/// What ⋯ on Recipe detail offers, and doing it.
abstract final class RecipeMenu {
  /// The choices for the recipe with [recipeId], whose [post] is null when it
  /// isn't a friend's. Empty for the user's own, which has a pencil instead,
  /// and for one that its author doesn't share any more. A family recipe can
  /// only be reported.
  static List<RecipeChoice> choicesFor(String recipeId, FriendRecipe? post) {
    // Everybody can open our recipes, so only those can be shared.
    if (!UserRecipeId.isUsers(recipeId)) return const [.remix, .share];
    if (post == null || post.recipe.isHidden) return const [];

    // A family recipe stays in the family, so no copy of it is made.
    if (post.isForFamily) return const [.report];

    return const [.remix, .report];
  }

  static Future<void> open(
    BuildContext context,
    WidgetRef ref,
    String recipeId,
  ) async {
    final post = ref.read(friendPostProvider(recipeId));
    final choice = await showRecipeMenu(context, choicesFor(recipeId, post));
    if (choice == null || !context.mounted) return;

    switch (choice) {
      case .remix:
        await openRemix(context, ref, recipeId);
      case .share:
        await context.pushNamed(
          AppRoute.shareRecipe.name,
          pathParameters: {'id': recipeId},
        );
      case .report:
        if (post != null) await reportRecipe(context, ref, post);
    }
  }
}
