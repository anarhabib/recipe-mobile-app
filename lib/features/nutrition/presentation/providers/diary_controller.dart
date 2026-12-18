import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/nutrition/domain/services/week_days.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_state.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'diary_controller.g.dart';

/// Joins this week's meals with their recipes, and remembers the picked
/// day. It starts on today.
@riverpod
class DiaryController extends _$DiaryController {
  @override
  Future<DiaryState> build() async {
    final today = ref.watch(todayProvider);
    final repository = ref.watch(recipeRepositoryProvider);
    final week = WeekDays.containing(today);
    final todayIndex = today.weekday - DateTime.monday;

    final recipes = _valueOf(await repository.recipes());

    // Listens instead of watching: watching would show the loading shapes
    // and forget the picked day at every change.
    ref.listen(mealLogStoreProvider, (previous, next) {
      final logs = next.value;
      if (logs == null) return;

      // Meals are always logged for today, so a new one shows today.
      final isAdded = logs.length > (previous?.value?.length ?? 0);
      _showMeals(
        _mealsIn(week, logs, recipes),
        selectedIndex: isAdded ? todayIndex : null,
      );
    });

    final logs = await ref.read(mealLogStoreProvider.future);

    return DiaryState(
      week: week,
      weekMeals: _mealsIn(week, logs, recipes),
      selectedIndex: todayIndex,
    );
  }

  /// Shows the day at [index] of the week, from 0 for Monday.
  void selectDay(int index) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(selectedIndex: index));
  }

  /// Takes [meal] out of the diary.
  void removeMeal(DiaryMeal meal) {
    ref.read(mealLogStoreProvider.notifier).remove(meal.log);
  }

  /// Swaps the meals. Without [selectedIndex] the picked day stays.
  void _showMeals(List<DiaryMeal> weekMeals, {int? selectedIndex}) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        weekMeals: weekMeals,
        selectedIndex: selectedIndex ?? current.selectedIndex,
      ),
    );
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  static List<DiaryMeal> _mealsIn(
    List<DateTime> week,
    List<MealLog> logs,
    List<Recipe> recipes,
  ) {
    final days = week.toSet();
    final weekLogs = [
      for (final log in logs)
        if (days.contains(log.date)) log,
    ];

    return DiaryCalculator.meals(weekLogs, recipes);
  }
}
