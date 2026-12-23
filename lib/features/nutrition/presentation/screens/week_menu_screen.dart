import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/empty_note.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/presentation/providers/week_menu_controller.dart';
import 'package:mise/features/nutrition/presentation/providers/week_menu_state.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_loading.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_link.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_day.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_footer.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_numbers.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_title.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// The automatic week menu: seven days of meals to look through, change
/// and plan. Design: `design/screens/WeekMenu.dc.html`, screen 3.
class WeekMenuScreen extends ConsumerWidget {
  const new({super.key});

  static void _close(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.diary.name);
  }

  static Future<void> _save(
    BuildContext context,
    WidgetRef ref, {
    required bool fillsBasket,
  }) async {
    final texts = AppLocalizations.of(context);
    final controller = ref.read(weekMenuControllerProvider.notifier)
      ..savePlan();
    final count = fillsBasket ? await controller.fillBasket() : null;
    if (!context.mounted) return;

    AppToast.show(
      context,
      title: texts.weekMenuSaved,
      message: count == null
          ? texts.weekMenuSavedPlan
          : texts.weekMenuSavedBasket(count),
    );
    _close(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = ref.watch(weekMenuControllerProvider);
    final texts = AppLocalizations.of(context);
    final hasDishes = menu.value?.items.isNotEmpty ?? false;

    return LightPage(
      onBack: () => _close(context),
      footer: hasDishes
          ? WeekMenuFooter(
              onSave: () => unawaited(_save(context, ref, fillsBasket: true)),
              onSavePlan: () =>
                  unawaited(_save(context, ref, fillsBasket: false)),
            )
          : null,
      children: menu.when(
        data: (state) => [
          RiseIn(
            child: WeekMenuTitle(
              onAnother: hasDishes
                  ? ref.read(weekMenuControllerProvider.notifier).showAnother
                  : null,
            ),
          ),
          if (hasDishes)
            _Menu(key: ValueKey(state.variant), state: state)
          else
            EmptyNote(
              icon: Icons.calendar_month_outlined,
              text: texts.weekMenuNothing,
            ),
        ],
        loading: () => const [DiaryLoading()],
        error: (_, _) => [
          Text(texts.weekMenuError, style: AppTypography.body),
          GoalsLink(
            label: texts.retry,
            onTap: () => ref.invalidate(weekMenuControllerProvider),
          ),
        ],
      ),
    );
  }
}

/// The week's numbers and its days. A new menu rises in again.
class _Menu extends ConsumerWidget {
  const new({required this.state, super.key});

  final WeekMenuState state;

  static void _open(BuildContext context, Recipe recipe) {
    unawaited(
      context.pushNamed(
        AppRoute.recipe.name,
        pathParameters: {'id': recipe.id},
        extra: recipe,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: WeekMenuDay.gap,
      children: [
        RiseIn(
          order: 1,
          child: WeekMenuNumbers(state: state, languageCode: languageCode),
        ),
        for (final (index, day) in state.days.indexed)
          RiseIn(
            order: index + 2,
            child: WeekMenuDay(
              day: day,
              rows: state.rowsOn(day),
              calories: state.totalOn(day).calories.round(),
              languageCode: languageCode,
              onOpen: (recipe) => _open(context, recipe),
              onSwap: ref.read(weekMenuControllerProvider.notifier).swap,
            ),
          ),
      ],
    );
  }
}
