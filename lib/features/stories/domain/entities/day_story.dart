import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';

/// What the "Bugünkü nəticə" card shows: one day's protein and calories
/// next to the goals, and up to [mostMeals] of its meals.
class DayStory {
  const new({
    required this.day,
    required this.isToday,
    required this.calories,
    required this.protein,
    required this.goals,
    required this.meals,
  });

  /// Numbers come from the diary (`DiaryCalculator`), so the card says the
  /// same as the Diary. [meals] are all the meals of [day], in its order.
  factory of({
    required DateTime day,
    required DateTime today,
    required DailyGoals goals,
    required List<DiaryMeal> meals,
  }) {
    final eaten = DiaryCalculator.total(meals);

    return DayStory(
      day: day,
      isToday: day == today,
      calories: eaten.calories,
      protein: eaten.protein,
      goals: goals,
      meals: _withMostProtein(meals),
    );
  }

  /// The card has room for three round photos.
  static const mostMeals = 3;

  final DateTime day;
  final bool isToday;
  final double calories;
  final double protein;
  final DailyGoals goals;
  final List<DiaryMeal> meals;

  int get calorieGoal => goals.of(Nutrient.calories);

  int get proteinGoal => goals.of(Nutrient.protein);

  /// How full the rings are, from 0 to 1.
  double get calorieShare => goals.share(Nutrient.calories, calories);

  double get proteinShare => goals.share(Nutrient.protein, protein);

  /// Compared as the card shows it, in whole grams.
  bool get isProteinReached => protein.round() >= proteinGoal;

  /// The photo behind the share sheet, or null when no meal has one.
  String? get photo {
    return meals.map((meal) => meal.recipe?.image).nonNulls.firstOrNull;
  }

  /// On a day with more meals, those that gave the most protein. They stay
  /// in the day's order.
  static List<DiaryMeal> _withMostProtein(List<DiaryMeal> meals) {
    if (meals.length <= mostMeals) return meals;

    final byProtein = [...meals]
      ..sort(
        (one, other) =>
            other.nutrition.protein.compareTo(one.nutrition.protein),
      );
    final chosen = Set<DiaryMeal>.identity()..addAll(byProtein.take(mostMeals));

    return meals.where(chosen.contains).toList();
  }
}
