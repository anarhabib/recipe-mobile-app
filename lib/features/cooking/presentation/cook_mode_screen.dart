import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/widgets/pull_down_to_close.dart';
import 'package:mise/features/cooking/presentation/cook_mode_controller.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_error.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_frame.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_loading.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_steps.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_top_bar.dart';
import 'package:mise/features/cooking/presentation/widgets/exact_alarm_sheet.dart';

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

  /// Logs the meal, then offers to share it as a story. Closing that page
  /// goes to the Diary.
  void _finish(BuildContext context, WidgetRef ref) {
    final controller = ref.read(cookModeControllerProvider(recipeId).notifier);
    unawaited(controller.logMeal());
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

    return PullDownToClose(
      onClose: () => _close(context),
      child: CookFrame(
        session: cooking.value,
        topBar: CookTopBar(
          session: cooking.value,
          languageCode: languageCode,
          onClose: () => _close(context),
        ),
        body: cooking.when(
          data: (session) => CookSteps(
            session: session,
            languageCode: languageCode,
            controller: ref.read(provider.notifier),
            onToggleTimer: () => unawaited(_toggleTimer(context, ref)),
            onDone: () => _finish(context, ref),
          ),
          loading: CookLoading.new,
          error: (error, _) =>
              CookError(error: error, onRetry: () => ref.invalidate(provider)),
        ),
      ),
    );
  }
}
