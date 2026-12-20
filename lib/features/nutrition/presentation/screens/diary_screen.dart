import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/diary_dish.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_controller.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_add_choice.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_add_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_body.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_error.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_header.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_loading.dart';

/// The Diary tab: this week's days, nutrition rings and meals.
/// Design: `design/screens/Nutrition.dc.html`.
class DiaryScreen extends ConsumerWidget {
  const new({super.key});

  /// The photo doesn't fly: the same dish can be in the list twice.
  static void _openMeal(BuildContext context, DiaryMeal meal) {
    final opening = switch (meal.dish) {
      RecipeDiaryDish(:final recipe) => context.pushNamed(
        AppRoute.recipe.name,
        pathParameters: {'id': recipe.id},
        extra: recipe,
      ),
      OwnDiaryDish(:final summary) => _openOwn(context, summary.meal.id),
    };
    unawaited(opening);
  }

  static Future<Object?> _openOwn(BuildContext context, String? id) {
    return context.pushNamed(
      AppRoute.ownMeal.name,
      queryParameters: {AppRoute.ownMealId: ?id},
    );
  }

  static Future<void> _add(BuildContext context) async {
    final choice = await showDiaryAddSheet(context);
    if (!context.mounted) return;

    switch (choice) {
      case AddFromRecipes():
        // Dishes are picked on Discover.
        context.goNamed(AppRoute.discover.name);
      case AddNewOwnMeal():
        unawaited(_openOwn(context, null));
      case OpenOwnMeal(:final id):
        unawaited(_openOwn(context, id));
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diary = ref.watch(diaryControllerProvider);
    final controller = ref.read(diaryControllerProvider.notifier);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final today = ref.watch(todayProvider);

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
              onAdd: () => unawaited(_add(context)),
            ),
            diary.when(
              data: (state) => DiaryBody(
                state: state,
                languageCode: languageCode,
                onDaySelected: controller.selectDay,
                onMealOpened: (meal) => _openMeal(context, meal),
                onMealRemoved: controller.removeMeal,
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
