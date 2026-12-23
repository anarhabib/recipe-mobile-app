import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/nutrition/data/repositories/local_meal_log_repository.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';

/// A phone with a full disk.
class _FullStore implements LocalStore {
  @override
  String? read(StoreKey key) => null;

  @override
  Future<void> write(StoreKey key, String value) async {
    throw HiveError('Disk full');
  }
}

void main() {
  final meal = MealLog(
    date: DateTime(2026, 12, 8),
    slot: MealSlot.dinner,
    dish: const MealDish.recipe('shah-plov'),
    servings: 1.5,
  );
  const mealJson =
      '{"date":"2026-12-08","slot":"dinner",'
      '"recipe_id":"shah-plov","servings":1.5}';

  Future<List<MealLog>> load(String? saved) async {
    final store = MemoryLocalStore({StoreKey.mealLogs: ?saved});
    final result = await LocalMealLogRepository(store).logs();

    return (result as Ok<List<MealLog>>).value;
  }

  test('the first start has an empty diary', () async {
    expect(await load(null), isEmpty);
  });

  test('saves the day without a time', () async {
    final store = MemoryLocalStore();
    await LocalMealLogRepository(store).save([meal]);

    expect(store.read(StoreKey.mealLogs), '[$mealJson]');
  });

  test('reads a saved meal back on the same local day', () async {
    final logs = await load('[$mealJson]');

    // Equal only when it is local midnight, as the Diary's days are.
    expect(logs, [meal]);
  });

  test('keeps an own meal apart from recipes', () async {
    final own = meal.copyWith(dish: const MealDish.own('k3x9'));
    final store = MemoryLocalStore();
    await LocalMealLogRepository(store).save([own]);

    expect(store.read(StoreKey.mealLogs), contains('"recipe_id":"own:k3x9"'));
    expect(await load(store.read(StoreKey.mealLogs)), [own]);
  });

  for (final broken in ['not json', '{}']) {
    test('a diary saved as $broken starts empty', () async {
      expect(await load(broken), isEmpty);
    });
  }

  for (final broken in [
    '1',
    '{"date":"2026-12-08"}',
    mealJson.replaceFirst('dinner', 'brunch'),
    mealJson.replaceFirst('2026-12-08', 'today'),
  ]) {
    test('skips the meal $broken and keeps the others', () async {
      expect(await load('[$broken,$mealJson]'), [meal]);
    });
  }

  test('a failed save is a DataFailure, not an exception', () async {
    final result = await LocalMealLogRepository(_FullStore()).save([meal]);

    expect((result as Err<void>).failure, isA<DataFailure>());
  });
}
