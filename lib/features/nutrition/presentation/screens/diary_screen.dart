import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_controller.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_body.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_error.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_header.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_loading.dart';

/// The Diary tab: this week's days, nutrition rings and meals.
/// Design: `design/screens/Nutrition.dc.html`.
class DiaryScreen extends ConsumerWidget {
  const new({super.key});

  /// The photo doesn't fly: the same dish can be in the list twice.
  static void _openRecipe(BuildContext context, DiaryMeal meal) {
    unawaited(
      context.pushNamed(
        AppRoute.recipe.name,
        pathParameters: {'id': meal.recipe.id},
        extra: meal.recipe,
      ),
    );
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
              // Dishes are picked on Discover.
              onAdd: () => context.goNamed(AppRoute.discover.name),
            ),
            diary.when(
              data: (state) => DiaryBody(
                state: state,
                languageCode: languageCode,
                onDaySelected: controller.selectDay,
                onMealOpened: (meal) => _openRecipe(context, meal),
                onMealRemoved: controller.removeMeal,
              ),
              loading: () => const DiaryLoading(),
              error: (_, _) => DiaryError(
                onRetry: () => ref
                  ..invalidate(mealLogStoreProvider)
                  ..invalidate(diaryControllerProvider),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
