import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/sync_row.dart';
import 'package:nush/core/sync/synced_table.dart';
import 'package:nush/features/nutrition/data/dtos/own_meal_dto.dart';
import 'package:nush/features/nutrition/data/dtos/own_meal_line_dto.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// The user's own meals in the account. The ingredients of a meal are one
/// JSON column, because they are always read and written together.
class OwnMealsTable implements SyncedTable {
  const new(this._ref);

  final Ref _ref;

  @override
  String get name => 'own_meals';

  @override
  String get keyColumn => 'id';

  @override
  StoreKey get listKey => StoreKey.ownMeals;

  @override
  StoreKey get copyKey => StoreKey.syncedOwnMeals;

  @override
  ProviderListenable<Object?> get changes => ownMealsProvider;

  @override
  Future<void> ready() async {}

  /// The list has the newest first, rows have it last.
  @override
  List<SyncRow> get rows {
    final meals = _ref.read(ownMealsProvider);

    return [for (final meal in meals.reversed) _rowOf(meal)];
  }

  @override
  void replace(List<SyncRow> rows) {
    _ref.read(ownMealsProvider.notifier).replaceAll([
      for (final row in rows.reversed) ?_mealOf(row),
    ]);
  }

  @override
  SyncRow? clean(SyncRow row) {
    final meal = _mealOf(row);

    return meal == null ? null : _rowOf(meal);
  }

  static SyncRow _rowOf(OwnMeal meal) {
    final dto = OwnMealDto.fromEntity(meal);

    return {
      'id': dto.id,
      'name': dto.name,
      'servings': dto.servings,
      'lines': [for (final line in dto.lines) line.toJson()],
      'is_hidden': dto.isHidden,
      'is_estimate': dto.isEstimate,
    };
  }

  static OwnMeal? _mealOf(SyncRow row) {
    if (row case {
      'id': final String id,
      'name': final String name,
      'servings': final int servings,
      'lines': final List<Object?> lines,
      'is_hidden': final bool isHidden,
    }) {
      final lineDtos = _linesOf(lines);
      if (lineDtos == null) return null;

      return OwnMealDto(
        id: id,
        name: name,
        servings: servings,
        lines: lineDtos,
        isHidden: isHidden,
        // Not there in what older versions of the app saved.
        isEstimate: row['is_estimate'] == true,
      ).toEntity();
    }

    return null;
  }

  /// Null when one line can't be read: it would be lost at the next save.
  static List<OwnMealLineDto>? _linesOf(List<Object?> lines) {
    final dtos = [
      for (final line in lines)
        if (line case {
          'ingredient_id': final String ingredientId,
          'amount': final num amount,
        })
          OwnMealLineDto(ingredientId: ingredientId, amount: amount.toDouble()),
    ];

    return dtos.length == lines.length ? dtos : null;
  }
}
