import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/stories/domain/entities/day_story.dart';

import '../../recipes/domain/recipe_builders.dart';

final _day = DateTime(2026, 12, 18);

DiaryMeal _meal(String id, double protein) {
  return DiaryMeal(
    log: MealLog(date: _day, slot: MealSlot.lunch, dish: MealDish.recipe(id)),
    dish: DiaryDish.recipe(testRecipe(id: id)),
    nutrition: Nutrition(
      calories: protein * 20,
      protein: protein,
      carbs: 0,
      fat: 0,
      fiber: 0,
    ),
  );
}

DayStory _story(List<DiaryMeal> meals, {DateTime? today}) {
  return DayStory.of(
    day: _day,
    today: today ?? _day,
    goals: const DailyGoals(
      picked: {Nutrient.calories: 2000, Nutrient.protein: 50},
    ),
    meals: meals,
  );
}

void main() {
  test('adds up the whole day next to the goals', () {
    final story = _story([_meal('one', 15), _meal('two', 10)]);

    expect((story.calories, story.protein), (500, 25));
    expect((story.calorieShare, story.proteinShare), (0.25, 0.5));
    expect(story.isProteinReached, isFalse);
  });

  test('the goal is reached as the card rounds it', () {
    expect(_story([_meal('one', 49.6)]).isProteinReached, isTrue);
    expect(_story([_meal('one', 49.4)]).isProteinReached, isFalse);
  });

  test('of many meals shows those with the most protein, in order', () {
    final story = _story([
      _meal('one', 12),
      _meal('two', 3),
      _meal('three', 40),
      _meal('four', 20),
    ]);

    expect(
      [for (final meal in story.meals) meal.recipe?.id],
      ['one', 'three', 'four'],
    );
    // The hidden meal still counts.
    expect(story.protein, 75);
  });

  test('knows a past day', () {
    expect(_story([]).isToday, isTrue);
    expect(_story([], today: DateTime(2026, 12, 19)).isToday, isFalse);
  });
}
