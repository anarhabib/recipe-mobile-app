import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';

/// Meals as rows of the account. The diary and the meal plan have the same
/// columns, each in its own table.
abstract final class MealRows {
  /// Meals have no id on the phone, so it is made of what the meal is. A
  /// number at the end tells two equal meals apart.
  static List<SyncRow> of(List<MealLog> meals) {
    final counts = <String, int>{};

    return [
      for (final meal in meals) _rowOf(MealLogDto.fromEntity(meal), counts),
    ];
  }

  static List<MealLog> mealsIn(List<SyncRow> rows) {
    return [for (final row in rows) ?_mealOf(row)?.toEntity()];
  }

  /// [row] with only the columns this app knows, or null when it can't be
  /// read.
  static SyncRow? clean(SyncRow row) {
    final meal = _mealOf(row);

    return meal == null ? null : _columnsOf(row['id'], meal);
  }

  static SyncRow _rowOf(MealLogDto meal, Map<String, int> counts) {
    final text =
        '${meal.date}/${meal.slot.name}/${meal.recipeId}/${meal.servings}';
    final count = counts.update(text, (old) => old + 1, ifAbsent: () => 1);

    return _columnsOf('$text/$count', meal);
  }

  static SyncRow _columnsOf(Object? id, MealLogDto meal) {
    return {
      'id': id,
      'date': meal.date,
      'meal': meal.slot.name,
      'recipe_id': meal.recipeId,
      'servings': meal.servings,
    };
  }

  static MealLogDto? _mealOf(SyncRow row) {
    if (row case {
      'id': String(),
      'date': final String date,
      'meal': final String slotName,
      'recipe_id': final String recipeId,
      'servings': final num servings,
    }) {
      final slot = MealSlot.values.asNameMap()[slotName];
      if (slot == null || DateTime.tryParse(date) == null) return null;

      return MealLogDto(
        date: date,
        slot: slot,
        recipeId: recipeId,
        servings: servings.toDouble(),
      );
    }

    return null;
  }
}
