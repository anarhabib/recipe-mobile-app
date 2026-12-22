import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/goal_weeks_badge.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/data/goal_weeks_done.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_state.dart';
import 'package:mise/features/nutrition/presentation/widgets/day_result_note.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_actions.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_list_title.dart';
import 'package:mise/features/nutrition/presentation/widgets/food_joke_card.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_list.dart';
import 'package:mise/features/nutrition/presentation/widgets/plan_card.dart';
import 'package:mise/features/nutrition/presentation/widgets/plan_section.dart';
import 'package:mise/features/nutrition/presentation/widgets/ring_card.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_strip.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_switch.dart';

/// The Diary under its header: the week, the rings and the picked day's
/// meals. A coming day shows its plan instead (`Planner.dc.html`).
class DiaryBody extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
    super.key,
  });

  final DiaryState state;
  final String languageCode;
  final DiaryActions actions;

  @override
  Widget build(BuildContext context) {
    final showsPlans =
        state.isAhead || (state.canPlan && state.plans.isNotEmpty);

    return Padding(
      padding: const .symmetric(horizontal: DiaryLayout.cardSide),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          RiseIn(
            order: 1,
            child: _Week(
              state: state,
              languageCode: languageCode,
              actions: actions,
            ),
          ),
          const _WeeksBadge(),
          const SizedBox(height: AppSpacing.gap14),
          RiseIn(
            order: 2,
            child: _DayCard(
              state: state,
              lang: languageCode,
              onShare: actions.shareDay,
            ),
          ),
          if (state.selectedDay == state.today)
            FoodJokeCard(languageCode: languageCode),
          if (!state.isAhead)
            _Meals(state: state, languageCode: languageCode, actions: actions),
          if (showsPlans)
            PlanSection(
              state: state,
              languageCode: languageCode,
              actions: actions,
            ),
        ],
      ),
    );
  }
}

/// The picked day's meals under their title.
class _Meals extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
  });

  final DiaryState state;
  final String languageCode;
  final DiaryActions actions;

  @override
  Widget build(BuildContext context) {
    final meals = state.meals;

    return Padding(
      padding: const .only(top: AppSpacing.gap18),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap10,
        children: [
          DiaryListTitle(
            title: AppLocalizations.of(context).diaryMeals,
            count: AppLocalizations.of(context).diaryMealCount(meals.length),
          ),
          MealList(
            key: ValueKey((state.weekOffset, state.selectedIndex)),
            meals: meals,
            languageCode: languageCode,
            onOpen: actions.openMeal,
            onRemove: actions.removeMeal,
          ),
        ],
      ),
    );
  }
}

/// ‹ The dates › over the week's days. The arrows stop at the limits.
class _Week extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
  });

  final DiaryState state;
  final String languageCode;
  final DiaryActions actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        WeekSwitch(
          week: state.week,
          languageCode: languageCode,
          onBack: state.canGoBack ? () => actions.moveWeek(-1) : null,
          onAhead: state.canGoAhead ? () => actions.moveWeek(1) : null,
        ),
        WeekStrip(
          week: state.week,
          selectedIndex: state.selectedIndex,
          plannedDays: state.plannedDays,
          languageCode: languageCode,
          onSelected: actions.selectDay,
        ),
        DayResultNote(state: state),
      ],
    );
  }
}

/// The rings for today and past days; the planned total for coming ones.
class _DayCard extends StatelessWidget {
  const new({required this.state, required this.lang, required this.onShare});

  final DiaryState state;
  final String lang;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return BlurSwap(
      alignment: .topCenter,
      child: state.isAhead
          ? PlanCard(
              key: const ValueKey('plan'),
              planned: state.planned,
              languageCode: lang,
            )
          : RingCard(
              key: const ValueKey('rings'),
              eaten: state.eaten,
              languageCode: lang,
              // A day without meals has nothing to share.
              onShare: state.meals.isEmpty ? null : onShare,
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
