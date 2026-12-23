import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/core/widgets/ask_plan.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/presentation/providers/diary_controller.dart';
import 'package:nush/features/nutrition/presentation/snack_flow.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_actions.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_add_choice.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_add_sheet.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_body.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_error.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_header.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_loading.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/planner/data/plan_day.dart';

/// The Diary tab: a week's days, nutrition rings, meals and plan.
/// Design: `design/screens/Nutrition.dc.html` and `Planner.dc.html`.
class DiaryScreen extends ConsumerWidget {
  const new({super.key});

  /// The photo doesn't fly: the same dish can be in the list twice.
  static void _openMeal(BuildContext context, WidgetRef ref, DiaryMeal meal) {
    final opening = switch (meal.dish) {
      RecipeDiaryDish(:final recipe) => context.pushNamed(
        AppRoute.recipe.name,
        pathParameters: {'id': recipe.id},
        extra: recipe,
      ),
      OwnDiaryDish(:final summary) => _openOwn(context, id: summary.meal.id),
      FoodDiaryDish(:final ingredient) => changeSnack(
        context,
        ref,
        meal: meal,
        food: ingredient,
      ),
    };
    unawaited(opening);
  }

  static void _shareDay(BuildContext context, DateTime day) {
    unawaited(
      context.pushNamed(
        AppRoute.shareDay.name,
        pathParameters: {'day': _dateText(day)},
      ),
    );
  }

  /// [day] as `yyyy-mm-dd`.
  static String _dateText(DateTime day) {
    return day.toIso8601String().substring(0, _dateLength);
  }

  static Future<Object?> _openOwn(
    BuildContext context, {
    String? id,
    DateTime? planDay,
  }) {
    final day = planDay == null ? null : _dateText(planDay);

    return context.pushNamed(
      AppRoute.ownMeal.name,
      queryParameters: {AppRoute.ownMealId: ?id, AppRoute.ownMealPlanDay: ?day},
    );
  }

  /// `yyyy-mm-dd`.
  static const _dateLength = 10;

  /// [planDay] is the coming day picked, or null to log what was eaten.
  static Future<void> _add(
    BuildContext context,
    WidgetRef ref,
    DateTime? planDay,
  ) async {
    final choice = await showDiaryAddSheet(context, planDay: planDay);
    if (!context.mounted) return;

    switch (choice) {
      case AddFromRecipes():
        // Dishes are picked on Discover, and planned from their page.
        ref.read(planDayProvider.notifier).set(planDay);
        context.goNamed(AppRoute.discover.name);
      case AddSnack():
        await addSnack(context, ref);
      case AddNewOwnMeal():
        unawaited(_openOwn(context, planDay: planDay));
      case AddFromPhoto():
        unawaited(context.pushNamed(AppRoute.platePhoto.name));
      case OpenOwnMeal(:final id):
        unawaited(_openOwn(context, id: id));
      case PlanOwnMeal(:final id):
        await _planOwn(context, ref, id, planDay);
      case null:
        break;
    }
  }

  static Future<void> _planOwn(
    BuildContext context,
    WidgetRef ref,
    String id,
    DateTime? planDay,
  ) async {
    final meals = ref.read(ownMealsProvider).where((meal) => meal.id == id);
    if (meals.isEmpty) return;

    final languageCode = ref.read(appLocaleProvider).languageCode;
    final plan = await askPlan(
      context,
      dish: MealDish.own(id),
      name: meals.first.name,
      now: ref.read(clockProvider)(),
      languageCode: languageCode,
      preferredDay: planDay,
    );
    if (plan == null || !context.mounted) return;

    ref.read(mealPlanStoreProvider.notifier).add(plan);
    showPlanned(context, plan, languageCode);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diary = ref.watch(diaryControllerProvider);
    final controller = ref.read(diaryControllerProvider.notifier);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final today = ref.watch(todayProvider);
    final planDay = diary.value?.isAhead ?? false
        ? diary.value?.selectedDay
        : null;

    // The tab runs under the floating nav, and the bottom padding already
    // includes it, so the last meal can scroll above the nav.
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap16;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: .only(top: AppSpacing.screenTop, bottom: bottom),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.gap18,
          children: [
            DiaryHeader(
              date: diary.value?.selectedDay ?? today,
              languageCode: languageCode,
              isPlanning: planDay != null,
              onAdd: () => unawaited(_add(context, ref, planDay)),
            ),
            diary.when(
              data: (state) => DiaryBody(
                state: state,
                languageCode: languageCode,
                actions: DiaryActions(
                  selectDay: controller.selectDay,
                  moveWeek: controller.moveWeek,
                  openMeal: (meal) => _openMeal(context, ref, meal),
                  removeMeal: controller.removeMeal,
                  removePlan: controller.removePlan,
                  eatPlanned: (plan) => unawaited(controller.eatPlanned(plan)),
                  shareDay: () => _shareDay(context, state.selectedDay),
                ),
              ),
              loading: () => const DiaryLoading(),
              error: (_, _) => DiaryError(
                onRetry: () => ref
                  ..invalidate(mealLogStoreProvider)
                  ..invalidate(allIngredientsProvider)
                  ..invalidate(diaryControllerProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
