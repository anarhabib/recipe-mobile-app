import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/community/data/friend_cards.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';
import 'package:mise/features/community/presentation/ask_report.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// "Report" under the ingredients of a friend's recipe. Once it is sent, the
/// page closes: the user doesn't see that recipe any more. Nothing for every
/// other recipe.
class ReportRecipeButton extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  Future<void> _report(
    BuildContext context,
    WidgetRef ref,
    FriendRecipe post,
  ) async {
    final isSent = await askReport(
      context,
      ref,
      authorId: post.authorId,
      recipeId: post.recipe.id,
    );
    if (!isSent || !context.mounted) return;

    context.canPop() ? context.pop() : context.goNamed(AppRoute.discover.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final post = ref.watch(friendPostProvider(recipeId));
    if (post == null || post.recipe.isHidden) return const SizedBox.shrink();

    final colors = Theme.of(context).colorScheme;

    return RecipeActionButton(
      icon: Icons.flag_outlined,
      label: AppLocalizations.of(context).report,
      fill: colors.surface.withValues(alpha: RecipeDetailLayout.howToFill),
      contentColor: colors.onSurface,
      tinted: false,
      onTap: () => unawaited(_report(context, ref, post)),
    );
  }
}
