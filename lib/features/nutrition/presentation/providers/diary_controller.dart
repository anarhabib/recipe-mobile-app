import 'package:mise/core/errors/result.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meal_summaries.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/nutrition/domain/services/week_days.dart';
import 'package:mise/features/nutrition/presentation/providers/diary_state.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'diary_controller.g.dart';

/// Joins this week's meals with their recipes and own meals, and remembers
/// the picked day. It starts on today.
@riverpod
class DiaryController extends _$DiaryController {
  // What the week's meals are made of. They are kept between changes, so
  // a change needs no new loading.
  List<DateTime> _week = const [];
  List<Recipe> _recipes = const [];
  List<MealLog> _logs = const [];
  List<OwnMealSummary> _ownMeals = const [];

  @override
  Future<DiaryState> build() async {
    final today = ref.watch(todayProvider);
    final repository = ref.watch(recipeRepositoryProvider);
    final todayIndex = today.weekday - DateTime.monday;

    _week = WeekDays.containing(today);
    _recipes = _valueOf(await repository.recipes());
    _ownMeals = await ref.read(ownMealSummariesProvider.future);
    _logs = await ref.read(mealLogStoreProvider.future);
    _listenToChanges(todayIndex);

    return DiaryState(
      week: _week,
      weekMeals: _weekMeals(),
      selectedIndex: todayIndex,
    );
  }

  /// Listens instead of watching: watching would show the loading shapes
  /// and forget the picked day at every change.
  void _listenToChanges(int todayIndex) {
    ref
      ..listen(mealLogStoreProvider, (previous, next) {
        final logs = next.value;
        if (logs == null) return;

        // Meals are always logged for today, so a new one shows today.
        final isAdded = logs.length > (previous?.value?.length ?? 0);
        _logs = logs;
        _showMeals(_weekMeals(), selectedIndex: isAdded ? todayIndex : null);
      })
      // A changed own meal shows its new numbers on every day.
      ..listen(ownMealSummariesProvider, (_, next) {
        final ownMeals = next.value;
        if (ownMeals == null) return;

        _ownMeals = ownMeals;
        _showMeals(_weekMeals());
      });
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

  List<DiaryMeal> _weekMeals() {
    final days = _week.toSet();
    final weekLogs = [
      for (final log in _logs)
        if (days.contains(log.date)) log,
    ];

    return DiaryCalculator.meals(weekLogs, _recipes, ownMeals: _ownMeals);
  }
}
