import 'dart:math';

import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/planner/domain/entities/menu_item.dart';
import 'package:nush/features/planner/domain/entities/menu_request.dart';
import 'package:nush/features/planner/domain/entities/menu_task.dart';
import 'package:nush/features/planner/domain/services/menu_cost.dart';
import 'package:nush/features/planner/domain/services/menu_pool.dart';
import 'package:nush/features/planner/domain/services/menu_tasks.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/domain/services/pantry_match.dart';

/// Puts a week's menu together from our recipes, for the user's goals.
///
/// It fills one task after another with the dish that costs least
/// (`MenuCost`), then goes over the week again, because a later dish can
/// make an earlier choice worse. It stops when nothing changes any more.
class WeekMenuBuilder {
  new(List<Recipe> recipes, this._request)
    : _pool = MenuPool(recipes, _request),
      _cost = MenuCost(_request.goals),
      _taste = _tasteOf(recipes, _request.variant),
      _missing = _missingOf(recipes, _request.pantryIds);

  final MenuRequest _request;
  final MenuPool _pool;
  final MenuCost _cost;

  /// A small random cost for each recipe, so variants differ.
  final Map<String, double> _taste;

  /// How many ingredients of each recipe aren't at home. Empty when that
  /// doesn't matter.
  final Map<String, int> _missing;

  static const _tasteWeight = 1.2;
  static const _mostRounds = 4;
  static const _servingChoices = [1.0, 1.5, 2.0];

  static Map<String, double> _tasteOf(List<Recipe> recipes, int variant) {
    final random = Random(variant);

    return {
      for (final recipe in recipes)
        recipe.id: random.nextDouble() * _tasteWeight,
    };
  }

  static Map<String, int> _missingOf(
    List<Recipe> recipes,
    Set<String>? pantryIds,
  ) {
    if (pantryIds == null) return const {};

    return {
      for (final recipe in recipes)
        recipe.id: PantryMatch.missingCount(recipe, pantryIds),
    };
  }

  /// One item for each task. A task no recipe fits is left out.
  List<MenuItem> build() {
    final tasks = MenuTasks.of(_request);
    var menu = <MenuItem>[];

    for (var round = 0; round < _mostRounds; round++) {
      final before = menu;
      for (final task in tasks) {
        menu = _withBest(menu, task);
      }
      if (_isSame(before, menu)) break;
    }

    return menu;
  }

  /// [menu] with another dish for [task], none of [rejectedIds]. The rest
  /// stays as it is, and so does everything when no other dish is left.
  List<MenuItem> swap(
    List<MenuItem> menu,
    MenuTask task, {
    required Set<String> rejectedIds,
  }) {
    final shownId = menu.firstWhere((item) => item.task == task).recipe.id;

    return _withBest(menu, task, rejectedIds: rejectedIds, shownId: shownId);
  }

  List<MenuItem> _withBest(
    List<MenuItem> menu,
    MenuTask task, {
    Set<String> rejectedIds = const {},
    String? shownId,
  }) {
    final others = [
      for (final item in menu)
        if (item.task != task) item,
    ];
    final days = [
      for (final meal in task.meals)
        (slot: meal.slot, portions: _portionsOn(meal.date, others)),
    ];
    final dishes = _pool.dishesFor(
      task,
      usedIds: _usedIds(others),
      shownId: shownId,
    );
    MenuItem? best;
    var lowest = double.infinity;

    for (final (item, nutrition) in _choicesFor(task, dishes, rejectedIds)) {
      final cost = _costOf(item, others) + _costOfDays(days, item, nutrition);
      if (cost >= lowest) continue;

      best = item;
      lowest = cost;
    }

    return best == null ? menu : [...others, best];
  }

  /// The dishes the week has already, planned or chosen.
  Set<String> _usedIds(List<MenuItem> others) {
    return {
      for (final item in others) item.recipe.id,
      for (final meal in _request.kept) ?meal.recipe?.id,
    };
  }

  /// Each of [dishes] in every size, with what it brings to one meal.
  Iterable<(MenuItem, Nutrition)> _choicesFor(
    MenuTask task,
    List<MenuDish> dishes,
    Set<String> rejectedIds,
  ) sync* {
    for (final (:recipe, :perServing) in dishes) {
      if (rejectedIds.contains(recipe.id)) continue;

      for (final servings in _servingChoices) {
        yield (
          MenuItem(task: task, recipe: recipe, servings: servings),
          NutritionCalculator.scaled(perServing, servings),
        );
      }
    }
  }

  double _costOf(MenuItem item, List<MenuItem> others) {
    final id = item.recipe.id;
    final timesElsewhere =
        others.where((other) => other.recipe.id == id).length +
        _request.kept.where((meal) => meal.recipe?.id == id).length;

    return (_taste[id] ?? 0) +
        _cost.ofDish(
          item.recipe,
          item.task,
          servings: item.servings,
          timesElsewhere: timesElsewhere,
          missingCount: _missing[id] ?? 0,
        );
  }

  double _costOfDays(
    List<({MealSlot slot, List<MenuPortion> portions})> days,
    MenuItem item,
    Nutrition nutrition,
  ) {
    return days.fold(0, (sum, day) {
      final portion = (
        slot: day.slot,
        nutrition: nutrition,
        recipe: item.recipe,
      );

      return sum + _cost.ofDay([...day.portions, portion]);
    });
  }

  /// What the day already has: kept meals and the other dishes.
  List<MenuPortion> _portionsOn(DateTime day, List<MenuItem> items) {
    return [
      for (final kept in _request.kept)
        if (kept.log.date == day)
          (slot: kept.log.slot, nutrition: kept.nutrition, recipe: kept.recipe),
      for (final item in items)
        for (final meal in item.task.meals)
          if (meal.date == day)
            (
              slot: meal.slot,
              nutrition: NutritionCalculator.scaled(
                NutritionCalculator.perServing(item.recipe),
                item.servings,
              ),
              recipe: item.recipe,
            ),
    ];
  }

  static bool _isSame(List<MenuItem> before, List<MenuItem> after) {
    return before.length == after.length && after.every(before.contains);
  }
}
