import 'package:nush/core/errors/result.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/own_meal_summaries.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/nutrition/domain/services/week_days.dart';
import 'package:nush/features/nutrition/presentation/providers/diary_state.dart';
import 'package:nush/features/own_recipes/data/recipes_with_own.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/planner/domain/services/plan_days.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'diary_controller.g.dart';

/// Joins one week's meals and planned meals with their recipes and own
/// meals, and remembers the picked week and day. It starts on today.
@riverpod
class DiaryController extends _$DiaryController {
  // What the week's meals are made of. They are kept between changes, so
  // a change needs no new loading.
  DateTime _today = DateTime(0);
  List<Recipe> _recipes = const [];
  List<MealLog> _logs = const [];
  List<OwnMealSummary> _ownMeals = const [];
  List<Ingredient> _foods = const [];

  @override
  Future<DiaryState> build() async {
    final repository = ref.watch(recipesWithOwnProvider);
    _today = ref.watch(todayProvider);
    _recipes = _valueOf(await repository.recipes());
    _ownMeals = await ref.read(ownMealSummariesProvider.future);
    _foods = await ref.read(allIngredientsProvider.future);
    _logs = await ref.read(mealLogStoreProvider.future);
    _listenToChanges();

    return _stateFor(weekOffset: 0, selectedIndex: _todayIndex);
  }

  int get _todayIndex => _today.weekday - DateTime.monday;

  /// Shows the day at [index] of the week, from 0 for Monday.
  void selectDay(int index) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(current.copyWith(selectedIndex: index));
  }

  /// Shows the week [by] weeks away from the shown one, on the same weekday.
  void moveWeek(int by) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      _stateFor(
        weekOffset: PlanDays.clampWeek(current.weekOffset + by),
        selectedIndex: current.selectedIndex,
      ),
    );
  }

  /// Takes [meal] out of the diary.
  void removeMeal(DiaryMeal meal) {
    ref.read(mealLogStoreProvider.notifier).remove(meal.log);
  }

  /// Takes [plan] out of the plan.
  void removePlan(DiaryMeal plan) {
    ref.read(mealPlanStoreProvider.notifier).remove(plan.log);
  }

  /// Writes [plan] into the diary as eaten now, and takes it off the plan.
  Future<void> eatPlanned(DiaryMeal plan) async {
    ref.read(mealPlanStoreProvider.notifier).remove(plan.log);
    final meals = ref.read(mealLogStoreProvider.notifier);
    final servings = plan.log.servings;
    await switch (plan.log.dish) {
      RecipeDish(:final id) => meals.logNow(id, servings: servings),
      OwnDish(:final id) => meals.logOwnNow(id, servings: servings),
      FoodDish(:final id) => meals.logFoodNow(id, servings),
    };
  }

  /// Listens instead of watching: watching would show the loading shapes
  /// and forget the picked day at every change.
  void _listenToChanges() {
    ref
      ..listen(mealLogStoreProvider, (previous, next) {
        final logs = next.value;
        if (logs == null) return;

        // Meals are always logged for today, so a new one shows today.
        final isAdded = logs.length > (previous?.value?.length ?? 0);
        _logs = logs;
        _refresh(showToday: isAdded);
      })
      // A changed own meal shows its new numbers on every day.
      ..listen(ownMealSummariesProvider, (_, next) {
        final ownMeals = next.value;
        if (ownMeals == null) return;

        _ownMeals = ownMeals;
        _refresh();
      })
      ..listen(mealPlanStoreProvider, (_, _) => _refresh());
  }

  /// Builds the state again from what changed. Without [showToday] the
  /// picked week and day stay.
  void _refresh({bool showToday = false}) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData(
      showToday
          ? _stateFor(weekOffset: 0, selectedIndex: _todayIndex)
          : _stateFor(
              weekOffset: current.weekOffset,
              selectedIndex: current.selectedIndex,
            ),
    );
  }

  DiaryState _stateFor({required int weekOffset, required int selectedIndex}) {
    final week = WeekDays.containing(PlanDays.mondayOf(_today, weekOffset));
    final days = week.toSet();
    final plans = ref.read(mealPlanStoreProvider);

    return DiaryState(
      week: week,
      today: _today,
      weekOffset: weekOffset,
      selectedIndex: selectedIndex,
      weekMeals: _mealsOf(_logs.where((log) => days.contains(log.date))),
      weekPlans: _mealsOf(
        plans.where(
          (plan) =>
              days.contains(plan.date) && PlanDays.canPlan(plan.date, _today),
        ),
      ),
    );
  }

  List<DiaryMeal> _mealsOf(Iterable<MealLog> logs) {
    return DiaryCalculator.meals(
      logs.toList(),
      _recipes,
      ownMeals: _ownMeals,
      foods: _foods,
    );
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}
