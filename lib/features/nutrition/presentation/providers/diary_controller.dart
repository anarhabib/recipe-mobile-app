import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/repositories/meal_log_repository_provider.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/nutrition/domain/services/week_days.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_state.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'diary_controller.g.dart';

/// Loads this week's meals with their recipes, and remembers the picked
/// day. It starts on today.
@riverpod
class DiaryController extends _$DiaryController {
  @override
  Future<DiaryState> build() async {
    final today = ref.watch(todayProvider);
    final mealLogs = ref.watch(mealLogRepositoryProvider);
    final recipeRepository = ref.watch(recipeRepositoryProvider);
    final week = WeekDays.containing(today);

    final logs = _valueOf(await mealLogs.logsBetween(week.first, week.last));
    final recipes = _valueOf(await recipeRepository.recipes());

    return DiaryState(
      week: week,
      weekMeals: DiaryCalculator.meals(logs, recipes),
      selectedIndex: today.weekday - DateTime.monday,
    );
  }

  /// Shows the day at [index] of the week, from 0 for Monday.
  void selectDay(int index) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(selectedIndex: index));
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}
