import 'package:flutter/widgets.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';

/// What the Diary's days, meals and planned meals do, handed down from the
/// screen.
class DiaryActions {
  const new({
    required this.selectDay,
    required this.moveWeek,
    required this.openMeal,
    required this.removeMeal,
    required this.removePlan,
    required this.eatPlanned,
    required this.shareDay,
  });

  final ValueChanged<int> selectDay;

  /// Shows the week this many weeks away: -1 or 1.
  final ValueChanged<int> moveWeek;

  /// Opens the recipe or own meal of a meal or a planned meal.
  final ValueChanged<DiaryMeal> openMeal;
  final ValueChanged<DiaryMeal> removeMeal;
  final ValueChanged<DiaryMeal> removePlan;
  final ValueChanged<DiaryMeal> eatPlanned;

  /// Opens the story card of the picked day.
  final VoidCallback shareDay;
}
