import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/services/diary_calculator.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

part 'diary_state.freezed.dart';

/// What the Diary shows: this week's days and meals, and the picked day.
@freezed
abstract class DiaryState with _$DiaryState {
  const factory({
    /// Monday to Sunday.
    required List<DateTime> week,
    required List<DiaryMeal> weekMeals,

    /// The picked day's place in [week], from 0.
    required int selectedIndex,
  }) = _DiaryState;

  const new _();

  DateTime get selectedDay => week[selectedIndex];

  /// The picked day's meals, breakfast first.
  List<DiaryMeal> get meals => [
    for (final meal in weekMeals)
      if (meal.log.date == selectedDay) meal,
  ];

  /// Everything eaten on the picked day.
  Nutrition get eaten => DiaryCalculator.total(meals);
}
