import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/features/community/presentation/ask_report.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';
import 'package:nush/features/community/presentation/widgets/author_problem.dart';
import 'package:nush/features/cooked/data/cooked_actions.dart';
import 'package:nush/features/cooked/data/recipe_cooks_source.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/presentation/share_cooked.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_menu_sheet.dart';
import 'package:nush/features/cooked/presentation/widgets/cooks_page.dart';

/// Everybody who cooked the recipe with [recipeId], with the photos the user
/// may see. The one with [firstPostId] comes first. The user can change or
/// remove their own, and report the others.
class CooksScreen extends ConsumerWidget {
  const new({required this.recipeId, this.firstPostId, super.key});

  final String recipeId;
  final int? firstPostId;

  Future<void> _more(
    BuildContext context,
    WidgetRef ref,
    CookedPost post,
  ) async {
    if (post.isMine) return await _changeMine(context, ref, post);

    await askReport(
      context,
      ref,
      authorId: post.userId,
      recipeId: post.contentId,
      thanks: AppLocalizations.of(context).cookedReportThanks,
    );
  }

  Future<void> _changeMine(
    BuildContext context,
    WidgetRef ref,
    CookedPost post,
  ) async {
    final choice = await showCookedMenu(
      context,
      canChange: ref.read(canShareCookedProvider(recipeId)),
    );
    if (choice == null || !context.mounted) return;

    switch (choice) {
      case .change:
        await shareCooked(context, ref, recipeId);
      case .remove:
        final isDone = await ref.read(cookedActionsProvider).remove(post);
        if (!isDone && context.mounted) sayCommunityFailed(context);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answer = ref.watch(recipeCooksProvider(recipeId));
    final cooks = answer.value;

    return LightPage(
      onBack: () => context.canPop()
          ? context.pop()
          : context.goNamed(
              AppRoute.recipe.name,
              pathParameters: {'id': recipeId},
            ),
      children: [
        if (cooks != null)
          CooksPage(
            cooks: cooks,
            firstPostId: firstPostId,
            onMore: (post) => _more(context, ref, post),
          )
        else if (answer.hasError)
          AuthorProblem(
            isNotFound: false,
            onRetry: () => ref.invalidate(recipeCooksProvider(recipeId)),
          ),
      ],
    );
  }
}
