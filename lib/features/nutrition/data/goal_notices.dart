import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/data/goal_notices_on.dart';
import 'package:mise/features/nutrition/data/goal_notifier_provider.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meal_summaries.dart';
import 'package:mise/features/nutrition/domain/entities/goal_notice.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/nutrition/domain/services/goal_day.dart';
import 'package:mise/features/own_recipes/data/recipes_with_own.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_notices.g.dart';

typedef _Day = ({DateTime date, int goal, double eaten});

/// Keeps the notifications about the calorie goal right. It starts again
/// with every meal, goal, language and day. `App` holds it.
///
/// A meal that goes over the goal is told at once. Under the goal, the
/// phone reminds in the evening. Only today and tomorrow are planned, so
/// someone who stops opening the app is left in peace.
@Riverpod(keepAlive: true)
class GoalNotices extends _$GoalNotices {
  _Day? _last;

  @override
  Future<void> build() async {
    final goals = ref.watch(dailyGoalsStoreProvider);
    final isOn = ref.watch(goalNoticesOnProvider) && !goals.isStandard;
    final notifier = ref.watch(phoneGoalNoticesProvider);
    if (!isOn) {
      // Nothing is planned at the start of the app when it was off before.
      if (_last != null) await notifier.plan(const []);
      _last = null;

      return;
    }

    final texts = lookupAppLocalizations(ref.watch(appLocaleProvider));
    final date = ref.watch(todayProvider);
    final eaten = await _eatenOn(date);
    // A newer start has taken over.
    if (eaten == null || !ref.mounted) return;

    final before = _last;
    final day = (date: date, goal: goals.of(.calories), eaten: eaten);
    _last = day;

    final evenings = _evenings(texts, day);
    if (_hasJustPassed(before, day)) await notifier.show(_passed(texts, day));
    await notifier.plan(evenings);
  }

  /// Null when the recipes or the ingredients can't be read.
  Future<double?> _eatenOn(DateTime date) async {
    final repository = ref.watch(recipesWithOwnProvider);
    final logs = await ref.watch(mealLogStoreProvider.future);
    final recipes = await repository.recipes();
    final List<OwnMealSummary> ownMeals;
    final List<Ingredient> foods;
    try {
      ownMeals = await ref.watch(ownMealSummariesProvider.future);
      foods = await ref.watch(allIngredientsProvider.future);
    } on Failure {
      return null;
    }

    return switch (recipes) {
      Ok(:final value) => DiaryCalculator.total(
        DiaryCalculator.meals(
          logs.where((log) => log.date == date).toList(),
          value,
          ownMeals: ownMeals,
          foods: foods,
        ),
      ).calories,
      Err() => null,
    };
  }

  // Only a meal counts. A lower goal or a new day is no reason to tell.
  static bool _hasJustPassed(_Day? before, _Day now) {
    if (before == null || before.date != now.date) return false;
    if (before.goal != now.goal) return false;

    return GoalDay.hasJustPassed(
      before: before.eaten,
      now: now.eaten,
      goal: now.goal,
    );
  }

  List<PlannedGoalNotice> _evenings(AppLocalizations texts, _Day day) {
    final (:date, :goal, :eaten) = day;
    final tonight = GoalDay.eveningOf(date);
    final tomorrow = DateTime(date.year, date.month, date.day + 1);
    final isStillToday = tonight.isAfter(ref.read(clockProvider)());

    return [
      if (isStillToday && GoalDay.isShort(eaten: eaten, goal: goal))
        (at: tonight, notice: eaten == 0 ? _empty(texts) : _short(texts, day)),
      (at: GoalDay.eveningOf(tomorrow), notice: _empty(texts)),
    ];
  }

  static GoalNotice _passed(AppLocalizations texts, _Day day) {
    return (
      title: texts.goalPassedTitle,
      body: texts.goalPassedBody(day.eaten.round(), day.goal),
    );
  }

  static GoalNotice _short(AppLocalizations texts, _Day day) {
    return (
      title: texts.goalShortTitle((day.goal - day.eaten).round()),
      body: texts.goalShortBody,
    );
  }

  static GoalNotice _empty(AppLocalizations texts) {
    return (title: texts.goalEmptyTitle, body: texts.goalEmptyBody);
  }
}
