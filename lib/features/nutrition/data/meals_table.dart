import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The diary in the account.
class MealsTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'meal_logs';

  @override
  String get keyColumn => 'id';

  @override
  StoreKey get listKey => StoreKey.mealLogs;

  @override
  StoreKey get copyKey => StoreKey.syncedMeals;

  @override
  ProviderListenable<Object?> get changes {
    return mealLogStoreProvider.select((meals) => meals.value);
  }

  @override
  Future<void> ready() => _ref.read(mealLogStoreProvider.future);

  /// Meals have no id on the phone, so it is made of what the meal is. A
  /// number at the end tells two equal meals apart.
  @override
  List<SyncRow> get rows {
    final counts = <String, int>{};

    return [
      for (final log in _ref.read(mealLogStoreProvider).value ?? <MealLog>[])
        _rowOf(MealLogDto.fromEntity(log), counts),
    ];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(mealLogStoreProvider.notifier).replaceAll([
      for (final row in rows) ?_mealOf(row)?.toEntity(),
    ]);
  }

  @override
  SyncRow? clean(SyncRow row) {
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
