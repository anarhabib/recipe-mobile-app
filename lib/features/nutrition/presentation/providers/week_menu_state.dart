import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/diary_dish.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/planner/domain/entities/menu_item.dart';
import 'package:mise/features/planner/domain/entities/menu_task.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/domain/services/pantry_match.dart';

part 'week_menu_state.freezed.dart';

/// One meal on the week menu page.
typedef MenuRow = ({
  DiaryMeal meal,

  /// What a swap changes, or null for a meal the user had planned.
  MenuTask? task,

  /// Whether it was cooked for the dinner before.
  bool isReady,

  /// How many ingredients are to buy. Null when the menu wasn't made from
  /// what is at home, and for a meal that needs no shopping of its own.
  int? missingCount,
});

/// The week menu as it is shown, before it is planned.
@freezed
abstract class WeekMenuState with _$WeekMenuState {
  const factory({
    required List<DateTime> days,
    required List<MenuItem> items,

    /// What the user had planned on [days].
    required List<DiaryMeal> kept,

    /// Counts the menus made, so a new one plays its entrance.
    @Default(0) int variant,

    /// What is at home, when the menu was made from it.
    Set<String>? pantryIds,
  }) = _WeekMenuState;

  const new _();

  /// The meals of [day], breakfast first.
  List<MenuRow> rowsOn(DateTime day) {
    return [
      for (final meal in kept)
        if (meal.log.date == day)
          (meal: meal, task: null, isReady: false, missingCount: null),
      for (final item in items)
        for (final plan in item.plans)
          if (plan.date == day)
            (
              meal: DiaryMeal(
                log: plan,
                dish: DiaryDish.recipe(item.recipe),
                nutrition: NutritionCalculator.scaled(
                  NutritionCalculator.perServing(item.recipe),
                  item.servings,
                ),
              ),
              task: item.task,
              isReady: day != item.task.cookingDay,
              missingCount: day == item.task.cookingDay
                  ? _missingOf(item)
                  : null,
            ),
    ]..sort(
      (first, second) =>
          first.meal.log.slot.index.compareTo(second.meal.log.slot.index),
    );
  }

  int? _missingOf(MenuItem item) {
    final pantryIds = this.pantryIds;
    if (pantryIds == null) return null;

    return PantryMatch.missingCount(item.recipe, pantryIds);
  }

  Nutrition totalOn(DateTime day) {
    return DiaryCalculator.total(rowsOn(day).map((row) => row.meal));
  }

  /// What an average day of the menu has.
  Nutrition get average {
    final week = DiaryCalculator.total(
      days.expand(rowsOn).map((row) => row.meal),
    );

    return NutritionCalculator.scaled(week, 1 / days.length);
  }

  int get dishCount => {
    for (final day in days)
      for (final row in rowsOn(day)) row.meal.log.dish,
  }.length;
}
