import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/planner/domain/services/plan_days.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

part 'diary_state.freezed.dart';

/// What the Diary shows: one week's days, meals and planned meals, and the
/// picked day.
@freezed
abstract class DiaryState with _$DiaryState {
  const factory({
    /// Monday to Sunday.
    required List<DateTime> week,
    required List<DiaryMeal> weekMeals,

    /// The picked day's place in [week], from 0.
    required int selectedIndex,

    /// The day it is now, at midnight.
    required DateTime today,

    /// The meals planned in [week]. Past days' plans are left out.
    @Default(<DiaryMeal>[]) List<DiaryMeal> weekPlans,

    /// Weeks from this one: -1 is last week.
    @Default(0) int weekOffset,
  }) = _DiaryState;

  const new _();

  DateTime get selectedDay => week[selectedIndex];

  /// The picked day's meals, breakfast first.
  List<DiaryMeal> get meals => [
    for (final meal in weekMeals)
      if (meal.log.date == selectedDay) meal,
  ];

  /// The picked day's planned meals, breakfast first.
  List<DiaryMeal> get plans => [
    for (final plan in weekPlans)
      if (plan.log.date == selectedDay) plan,
  ];

  /// The days of [week] with something planned.
  Set<DateTime> get plannedDays => {
    for (final plan in weekPlans) plan.log.date,
  };

  /// Whether the picked day can get a plan: today or later.
  bool get canPlan => PlanDays.canPlan(selectedDay, today);

  /// Whether the picked day is still to come, so it shows only its plan.
  bool get isAhead => PlanDays.isAhead(selectedDay, today);

  bool get canGoBack => weekOffset > -PlanDays.weeksBack;

  bool get canGoAhead => weekOffset < PlanDays.weeksAhead;

  /// Everything eaten on the picked day.
  Nutrition get eaten => DiaryCalculator.total(meals);

  /// Everything planned on the picked day.
  Nutrition get planned => DiaryCalculator.total(plans);
}
