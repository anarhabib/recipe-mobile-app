import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/goal_weeks_badge.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/features/nutrition/data/goal_weeks_done.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_state.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_list.dart';
import 'package:mise/features/nutrition/presentation/widgets/ring_card.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_strip.dart';

/// The Diary under its header: the week, the rings and the picked day's
/// meals.
class DiaryBody extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onDaySelected,
    required this.onMealOpened,
    required this.onMealRemoved,
    super.key,
  });

  final DiaryState state;
  final String languageCode;
  final ValueChanged<int> onDaySelected;
  final ValueChanged<DiaryMeal> onMealOpened;
  final ValueChanged<DiaryMeal> onMealRemoved;

  @override
  Widget build(BuildContext context) {
    final meals = state.meals;

    return Padding(
      padding: const .symmetric(horizontal: DiaryLayout.cardSide),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          RiseIn(
            order: 1,
            child: WeekStrip(
              week: state.week,
              selectedIndex: state.selectedIndex,
              languageCode: languageCode,
              onSelected: onDaySelected,
            ),
          ),
          const _WeeksBadge(),
          const SizedBox(height: AppSpacing.gap14),
          RiseIn(
            order: 2,
            child: RingCard(eaten: state.eaten, languageCode: languageCode),
          ),
          const SizedBox(height: AppSpacing.gap18),
          _MealsTitle(count: meals.length),
          const SizedBox(height: AppSpacing.gap10),
          MealList(
            key: ValueKey(state.selectedIndex),
            meals: meals,
            languageCode: languageCode,
            onOpen: onMealOpened,
            onRemove: onMealRemoved,
          ),
        ],
      ),
    );
  }
}

/// Takes no place before the first full week.
class _WeeksBadge extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weeks = ref.watch(goalWeeksDoneProvider).length;
    if (weeks == 0) return const SizedBox.shrink();

    return Padding(
      padding: const .only(top: AppSpacing.gap10),
      child: Align(
        alignment: .centerLeft,
        child: RiseIn(order: 1, child: GoalWeeksBadge(weeks: weeks)),
      ),
    );
  }
}

class _MealsTitle extends StatelessWidget {
  const new({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Padding(
      // Lines the texts up with the header above the cards.
      padding: const .symmetric(
        horizontal: AppSpacing.screenSide - DiaryLayout.cardSide,
      ),
      child: Row(
        crossAxisAlignment: .baseline,
        textBaseline: .alphabetic,
        children: [
          Expanded(child: SectionTitle(texts.diaryMeals)),
          Text(texts.diaryMealCount(count), style: AppTypography.caption),
        ],
      ),
    );
  }
}
