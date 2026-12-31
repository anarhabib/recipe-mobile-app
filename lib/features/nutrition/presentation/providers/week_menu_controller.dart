import 'package:nush/core/errors/result.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/own_meal_summaries.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/nutrition/presentation/providers/week_menu_state.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/planner/data/menu_choices_store.dart';
import 'package:nush/features/planner/domain/entities/menu_request.dart';
import 'package:nush/features/planner/domain/entities/menu_task.dart';
import 'package:nush/features/planner/domain/services/plan_days.dart';
import 'package:nush/features/planner/domain/services/plan_shopping.dart';
import 'package:nush/features/planner/domain/services/week_menu_builder.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'week_menu_controller.g.dart';

/// Makes the week menu, changes it, and writes it into the plan.
///
/// It reads the goals, choices and plan once instead of watching them:
/// the menu must not change by itself while the user looks at it.
@riverpod
class WeekMenuController extends _$WeekMenuController {
  List<Recipe> _recipes = const [];
  late MenuRequest _request;
  late WeekMenuBuilder _builder;

  /// The dishes the user has swapped away, so they don't come back at once.
  final Map<MenuTask, Set<String>> _rejected = {};

  @override
  Future<WeekMenuState> build() async {
    final result = await ref.read(recipeRepositoryProvider).recipes();
    _recipes = switch (result) {
      Ok(:final value) => value,
      // It becomes Riverpod's error state, which the page shows.
      Err(:final failure) => throw failure,
    };

    final days = PlanDays.menuDays(ref.read(todayProvider));
    final choices = ref.read(menuChoicesStoreProvider);
    final pantryIds = ref.read(pantryIdsProvider);
    _request = MenuRequest(
      days: days,
      goals: ref.read(dailyGoalsStoreProvider).asNutrition,
      kept: await _plannedOn(days),
      diet: choices.diet,
      isHealthyOnly: ref.read(healthyOnlyProvider),
      cooksAhead: choices.cooksAhead,
      avoidsRepeats: choices.avoidsRepeats,
      pantryIds: choices.usesPantry && pantryIds.isNotEmpty ? pantryIds : null,
      // Next week starts with another menu than this week.
      variant: days.first.millisecondsSinceEpoch ~/ _dayLength,
    );

    return _menuOf(_request);
  }

  static const int _dayLength = Duration.millisecondsPerDay;

  Future<List<DiaryMeal>> _plannedOn(List<DateTime> days) async {
    final ownMeals = await ref.read(ownMealSummariesProvider.future);

    return DiaryCalculator.meals(
      [
        for (final plan in ref.read(mealPlanStoreProvider))
          if (days.contains(plan.date)) plan,
      ],
      _recipes,
      ownMeals: ownMeals,
      foods: await ref.read(allIngredientsProvider.future),
    );
  }

  WeekMenuState _menuOf(MenuRequest request) {
    _rejected.clear();
    final suitable = FoodSafety.offered(
      _recipes,
      ref.read(foodPreferencesStoreProvider),
      canLeaveOut: false,
    );
    _builder = WeekMenuBuilder(suitable, request);

    return WeekMenuState(
      days: request.days,
      kept: request.kept,
      items: _builder.build(),
      variant: request.variant,
      pantryIds: request.pantryIds,
    );
  }

  /// Shows another whole menu.
  void showAnother() {
    if (!state.hasValue) return;

    _request = _request.copyWith(variant: _request.variant + 1);
    state = AsyncData(_menuOf(_request));
  }

  /// Puts another dish in the place of [task]'s. When every dish was
  /// turned down, it starts again with all but the shown one.
  void swap(MenuTask task) {
    final menu = state.value;
    if (menu == null) return;

    final shownId = menu.items.firstWhere((it) => it.task == task).recipe.id;
    final rejectedIds = _rejected.putIfAbsent(task, () => {})..add(shownId);
    var items = _builder.swap(menu.items, task, rejectedIds: rejectedIds);
    if (identical(items, menu.items)) {
      _rejected[task] = {shownId};
      items = _builder.swap(menu.items, task, rejectedIds: {shownId});
    }

    state = AsyncData(menu.copyWith(items: items));
  }

  /// Writes the menu into the plan.
  void savePlan() {
    final items = state.value?.items ?? const [];

    ref.read(mealPlanStoreProvider.notifier).addAll([
      for (final item in items) ...item.plans,
    ]);
  }

  /// Puts what the plan needs into the basket, without what is at home.
  /// Gives how many things that are.
  Future<int> fillBasket() async {
    final basket = ref.read(basketStoreProvider.notifier);
    final entries = PlanShopping.entriesFor(
      plans: ref.read(mealPlanStoreProvider),
      recipes: _recipes,
      pantryIds: ref.read(pantryIdsProvider),
      basket: await ref.read(basketStoreProvider.future),
      today: ref.read(todayProvider),
    );
    for (final entry in entries) {
      await basket.add(entry);
    }

    return PlanShopping.itemCount(entries);
  }
}
