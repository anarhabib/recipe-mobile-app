import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/recipes/domain/entities/health_problem.dart';

/// What the app jokes about today: a meal that isn't healthy, why, and
/// which of the two texts for it to use.
typedef FoodJoke = ({DiaryMeal meal, HealthProblem problem, bool isSecond});
