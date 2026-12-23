import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/recipes/domain/entities/health_problem.dart';

/// What the app jokes about today: a meal that isn't healthy, why, and
/// the day's number, which picks one of the texts for it.
typedef FoodJoke = ({DiaryMeal meal, HealthProblem problem, int dayNumber});
