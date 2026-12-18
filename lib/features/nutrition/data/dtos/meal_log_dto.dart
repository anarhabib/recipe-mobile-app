import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';

part 'meal_log_dto.freezed.dart';
part 'meal_log_dto.g.dart';

/// One meal of the diary as JSON stores it.
@freezed
abstract class MealLogDto with _$MealLogDto {
  const factory({
    /// Only the day, such as `2026-12-18`. Without a time and a time zone,
    /// a meal stays on its day when the user travels.
    required String date,
    required MealSlot slot,
    required String recipeId,
    required double servings,
  }) = _MealLogDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$MealLogDtoFromJson(json);

  factory fromEntity(MealLog log) {
    return MealLogDto(
      date: log.date.toIso8601String().substring(0, _dateLength),
      slot: log.slot,
      recipeId: log.recipeId,
      servings: log.servings,
    );
  }

  /// The length of `2026-12-18`.
  static const _dateLength = 10;

  /// Throws a [FormatException] when [date] is not a date.
  MealLog toEntity() {
    final day = DateTime.parse(date);

    return MealLog(
      date: DateTime(day.year, day.month, day.day),
      slot: slot,
      recipeId: recipeId,
      servings: servings,
    );
  }
}
