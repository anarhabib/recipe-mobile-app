import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/services/diary_calculator.dart';
import 'package:nush/features/planner/domain/entities/menu_item.dart';
import 'package:nush/features/planner/domain/entities/menu_request.dart';
import 'package:nush/features/planner/domain/services/week_menu_builder.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

import '../../../assets/seed/seed_recipes.dart';

const _plov = MealDish.recipe('shah-plov');

final List<DateTime> _days = [
  for (var day = 24; day <= 30; day++) DateTime(2026, 12, day),
];

Nutrition _goals(double calories) {
  final share = calories / 2000;

  return Nutrition(
    calories: calories,
    protein: 50 * share,
    carbs: 275 * share,
    fat: 78 * share,
    fiber: 28 * share,
  );
}

/// Uses our real recipes: whether a week can reach a goal depends on them.
void main() {
  late List<Recipe> recipes;

  setUpAll(() async => recipes = await loadSeedRecipes());

  List<MealLog> plansOf(List<MenuItem> menu) {
    return [for (final item in menu) ...item.plans];
  }

  double caloriesOn(DateTime day, List<MealLog> plans) {
    final meals = DiaryCalculator.meals([
      for (final plan in plans)
        if (plan.date == day) plan,
    ], recipes);

    return DiaryCalculator.total(meals).calories;
  }

  DiaryMeal keptMeal(String recipeId, DateTime day, MealSlot slot) {
    final recipe = recipes.singleWhere((it) => it.id == recipeId);

    return DiaryMeal(
      log: MealLog(date: day, slot: slot, dish: MealDish.recipe(recipeId)),
      dish: DiaryDish.recipe(recipe),
      nutrition: NutritionCalculator.perServing(recipe),
    );
  }

  for (final calories in [1400.0, 2000.0, 2600.0]) {
    test('every day comes near a goal of $calories kcal', () {
      for (var variant = 0; variant < 5; variant++) {
        final request = MenuRequest(
          days: _days,
          goals: _goals(calories),
          variant: variant,
        );
        final plans = plansOf(WeekMenuBuilder(recipes, request).build());

        expect(plans, hasLength(21));
        for (final day in _days) {
          expect(
            caloriesOn(day, plans),
            closeTo(calories, calories * 0.12),
            reason: 'variant $variant, $day',
          );
        }
      }
    });
  }

  test('a dinner is the next lunch, and no main dish is cooked twice', () {
    final request = MenuRequest(days: _days, goals: _goals(2000));
    final menu = WeekMenuBuilder(recipes, request).build();
    final plans = plansOf(menu);
    final mains = [
      for (final item in menu)
        if (!item.task.isBreakfast) item.recipe.id,
    ];

    MealDish dishAt(DateTime day, MealSlot slot) {
      return plans.singleWhere((it) => it.date == day && it.slot == slot).dish;
    }

    for (var index = 1; index < _days.length; index++) {
      expect(
        dishAt(_days[index], MealSlot.lunch),
        dishAt(_days[index - 1], MealSlot.dinner),
      );
    }
    expect(mains, hasLength(8));
    expect(mains.toSet(), hasLength(8));
  });

  test('without cooking ahead every lunch is its own dish', () {
    final request = MenuRequest(
      days: _days,
      goals: _goals(2000),
      cooksAhead: false,
    );

    expect(WeekMenuBuilder(recipes, request).build(), hasLength(21));
  });

  test('without repeats no dish is chosen twice, and swaps keep to it', () {
    final request = MenuRequest(
      days: _days,
      goals: _goals(2000),
      avoidsRepeats: true,
    );
    final builder = WeekMenuBuilder(recipes, request);
    var menu = builder.build();

    List<String> ids() => [for (final item in menu) item.recipe.id];

    expect(plansOf(menu), hasLength(21));
    expect(ids().toSet(), hasLength(menu.length));
    for (final task in [for (final item in menu) item.task]) {
      final old = menu.singleWhere((it) => it.task == task).recipe.id;
      menu = builder.swap(menu, task, rejectedIds: {old});

      expect(ids().toSet(), hasLength(menu.length));
    }
    for (final day in _days) {
      expect(caloriesOn(day, plansOf(menu)), closeTo(2000, 400));
    }
  });

  test('without repeats a planned dish is not chosen again', () {
    final request = MenuRequest(
      days: _days,
      goals: _goals(2000),
      avoidsRepeats: true,
      kept: [keptMeal('menemen', _days.first, MealSlot.breakfast)],
    );
    final menu = WeekMenuBuilder(recipes, request).build();

    expect(menu.map((it) => it.recipe.id), isNot(contains('menemen')));
  });

  test('too few dishes repeat instead of leaving meals empty', () {
    final few = [
      for (final id in ['menemen', 'piti', 'shah-plov'])
        recipes.singleWhere((it) => it.id == id),
    ];
    final request = MenuRequest(
      days: _days,
      goals: _goals(2000),
      avoidsRepeats: true,
    );

    expect(plansOf(WeekMenuBuilder(few, request).build()), hasLength(21));
  });

  test('keeps to the diet and to healthy dishes', () {
    final vegetarian = MenuRequest(
      days: _days,
      goals: _goals(1800),
      diet: Diet.vegetarian,
    );
    final healthy = MenuRequest(
      days: _days,
      goals: _goals(1800),
      isHealthyOnly: true,
    );

    expect(
      WeekMenuBuilder(recipes, vegetarian).build(),
      everyElement(
        predicate<MenuItem>((it) => it.recipe.diets.contains(Diet.vegetarian)),
      ),
    );
    expect(
      WeekMenuBuilder(recipes, healthy).build(),
      everyElement(
        predicate<MenuItem>((it) => HealthyCheck.isHealthy(it.recipe)),
      ),
    );
  });

  test('planned meals stay, and the rest of the day fits around them', () {
    final day = _days.first;
    final request = MenuRequest(
      days: _days,
      goals: _goals(2000),
      kept: [keptMeal('shah-plov', day, MealSlot.lunch)],
    );
    final plans = plansOf(WeekMenuBuilder(recipes, request).build());
    final plov = NutritionCalculator.perServing(
      recipes.singleWhere((it) => it.id == 'shah-plov'),
    );

    expect(plans, hasLength(20));
    expect(
      plans.where((it) => it.date == day && it.slot == MealSlot.lunch),
      isEmpty,
    );
    expect(plans.map((it) => it.dish), isNot(contains(_plov)));
    expect(caloriesOn(day, plans) + plov.calories, closeTo(2000, 240));
  });

  test('with a pantry there is less to buy, and the goal still holds', () {
    final pantryIds = {
      for (final id in ['menemen', 'piti', 'karniyarik', 'chicken-shish'])
        for (final line in recipes.singleWhere((it) => it.id == id).ingredients)
          line.ingredient.id,
    };

    int toBuy(List<MenuItem> menu) => {
      for (final item in menu)
        for (final line in item.recipe.ingredients)
          if (line.ingredient.isShoppable) line.ingredient.id,
    }.difference(pantryIds).length;

    final request = MenuRequest(days: _days, goals: _goals(2000));
    final usual = WeekMenuBuilder(recipes, request).build();
    final fromHome = WeekMenuBuilder(
      recipes,
      request.copyWith(pantryIds: pantryIds),
    ).build();

    printOnFailure('${toBuy(usual)} to ${toBuy(fromHome)}');
    expect(toBuy(fromHome), lessThan(toBuy(usual) * 0.8));
    for (final day in _days) {
      expect(caloriesOn(day, plansOf(fromHome)), closeTo(2000, 300));
    }
  });

  test('the same variant gives the same menu, another one another', () {
    List<MealLog> menuOf(int variant) {
      final request = MenuRequest(
        days: _days,
        goals: _goals(2000),
        variant: variant,
      );

      return plansOf(WeekMenuBuilder(recipes, request).build());
    }

    expect(menuOf(1), menuOf(1));
    expect(menuOf(1), isNot(menuOf(2)));
  });

  test('a swap changes only that dish, and never to a rejected one', () {
    final builder = WeekMenuBuilder(
      recipes,
      MenuRequest(days: _days, goals: _goals(2000)),
    );
    final menu = builder.build();
    final old = menu.first;
    final swapped = builder.swap(menu, old.task, rejectedIds: {old.recipe.id});

    expect(swapped, hasLength(menu.length));
    expect(
      swapped.singleWhere((it) => it.task == old.task).recipe.id,
      isNot(old.recipe.id),
    );
    expect(swapped, containsAll(menu.skip(1)));
  });

  test('without fitting recipes the menu is empty', () {
    final request = MenuRequest(days: _days, goals: _goals(2000));

    expect(WeekMenuBuilder(const [], request).build(), isEmpty);
  });
}
