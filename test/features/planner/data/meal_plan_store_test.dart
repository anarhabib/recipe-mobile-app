import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';

void main() {
  final kuku = MealLog(
    date: DateTime(2026, 12, 19),
    slot: MealSlot.breakfast,
    dish: const MealDish.recipe('kuku-herbs'),
  );
  final oats = MealLog(
    date: DateTime(2026, 12, 20),
    slot: MealSlot.lunch,
    dish: const MealDish.own('oats'),
  );

  ProviderContainer startApp(MemoryLocalStore phone) {
    return ProviderContainer.test(
      overrides: [localStoreProvider.overrideWithValue(phone)],
    );
  }

  test('planned meals stay after a restart', () {
    final phone = MemoryLocalStore();
    startApp(phone).read(mealPlanStoreProvider.notifier)
      ..add(kuku)
      ..add(oats);

    expect(startApp(phone).read(mealPlanStoreProvider), [kuku, oats]);
  });

  test('of two equal planned meals only one is removed', () {
    final app = startApp(MemoryLocalStore());
    app.read(mealPlanStoreProvider.notifier)
      ..add(kuku)
      ..add(kuku)
      ..remove(kuku);

    expect(app.read(mealPlanStoreProvider), [kuku]);
  });

  test('an unreadable plan starts empty', () {
    final phone = MemoryLocalStore({StoreKey.mealPlan: '{'});

    expect(startApp(phone).read(mealPlanStoreProvider), isEmpty);
  });
}
