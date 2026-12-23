import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/layout/screen_fold.dart';
import 'package:nush/core/layout/window_size.dart';
import 'package:nush/core/widgets/pull_down_to_close.dart';
import 'package:nush/features/cooking/domain/cooking_session.dart';
import 'package:nush/features/cooking/presentation/cook_mode_controller.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_error.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_frame.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_loading.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_panes.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_scaffold.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_steps.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_top_bar.dart';
import 'package:nush/features/cooking/presentation/widgets/exact_alarm_sheet.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/pantry/presentation/used_up_sheet.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// How to make: one step at a time, in large text on a dark screen, with a
/// timer for the steps that need one.
/// Design: `design/screens/Cook.dc.html`.
class CookModeScreen extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  void _close(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      // Opened from a link, so the recipe isn't underneath.
      context.goNamed(AppRoute.recipe.name, pathParameters: {'id': recipeId});
    }
  }

  /// Asks what ran out, when something at home was cooked with.
  Future<void> _askUsedUp(BuildContext context, WidgetRef ref) async {
    final session = ref.read(cookModeControllerProvider(recipeId)).value;
    final atHome = ref.read(pantryIdsProvider);
    final used = [
      for (final line in session?.recipe.ingredients ?? <RecipeIngredient>[])
        if (atHome.contains(line.ingredient.id)) line.ingredient,
    ];
    if (used.isEmpty) return;

    await showUsedUpSheet(
      context,
      ingredients: used,
      languageCode: ref.read(appLocaleProvider).languageCode,
    );
  }

  /// Logs the meal, then offers to share it as a story. Closing that page
  /// goes to the Diary.
  Future<void> _finish(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(cookModeControllerProvider(recipeId).notifier);
    unawaited(controller.logMeal());
    await _askUsedUp(context, ref);
    if (!context.mounted) return;

    context.pushReplacementNamed(
      AppRoute.cooked.name,
      pathParameters: {'id': recipeId},
    );
  }

  /// The first timer may also ask to let the phone ring on time.
  Future<void> _toggleTimer(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(cookModeControllerProvider(recipeId).notifier);
    final shouldAsk = await controller.toggleTimer();
    if (!shouldAsk || !context.mounted) return;

    final isAllowed = await showExactAlarmSheet(context);
    if (isAllowed) await controller.openExactSettings();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = cookModeControllerProvider(recipeId);
    final cooking = ref.watch(provider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    final session = cooking.value;
    final topBar = CookTopBar(
      session: session,
      languageCode: languageCode,
      onClose: () => _close(context),
    );
    // Two parts also on a phone that stands half folded, like a laptop.
    final hasPanes =
        WindowSize.of(context).isExpanded ||
        ScreenFold.tabletop(context) != null;

    Widget stepsOf(CookingSession session) => CookSteps(
      session: session,
      languageCode: languageCode,
      controller: ref.read(provider.notifier),
      onToggleTimer: hasPanes
          ? null
          : () => unawaited(_toggleTimer(context, ref)),
      onDone: () => unawaited(_finish(context, ref)),
      showsList: WindowSize.of(context).isExpanded,
    );

    return PullDownToClose(
      onClose: () => _close(context),
      child: CookScaffold(
        child: hasPanes && session != null
            ? CookPanes(
                session: session,
                topBar: topBar,
                steps: stepsOf(session),
                onToggleTimer: () => unawaited(_toggleTimer(context, ref)),
              )
            : CookFrame(
                session: session,
                topBar: topBar,
                body: cooking.when(
                  data: stepsOf,
                  loading: CookLoading.new,
                  error: (error, _) => CookError(
                    error: error,
                    onRetry: () => ref.invalidate(provider),
                  ),
                ),
              ),
      ),
    );
  }
}
