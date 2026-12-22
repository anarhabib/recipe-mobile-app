import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';

void main() {
  late DateTime now;
  late ProviderContainer container;

  setUp(() {
    now = DateTime(2026, 12, 18, 13, 20);
    container = ProviderContainer.test(
      overrides: [clockProvider.overrideWithValue(() => now)],
    );
  });

  Future<List<MealLog>> logs() => container.read(mealLogStoreProvider.future);

  test('logs one serving for the day and hour it is now', () async {
    await container.read(mealLogStoreProvider.notifier).logNow('menemen');

    expect(await logs(), [
      MealLog(
        date: DateTime(2026, 12, 18),
        slot: MealSlot.lunch,
        dish: const MealDish.recipe('menemen'),
      ),
    ]);
  });

  test('logs the servings that were planned', () async {
    await container
        .read(mealLogStoreProvider.notifier)
        .logNow('menemen', servings: 1.5);

    expect((await logs()).single.servings, 1.5);
  });

  test('after midnight the meal and today are on the new day', () async {
    container.listen(todayProvider, (_, _) {});
    expect(container.read(todayProvider), DateTime(2026, 12, 18));

    now = DateTime(2026, 12, 19, 0, 10);
    await container.read(mealLogStoreProvider.notifier).logNow('menemen');

    expect((await logs()).single.date, DateTime(2026, 12, 19));
    expect(container.read(todayProvider), DateTime(2026, 12, 19));
  });

  test('of two equal meals only one is removed', () async {
    final store = container.read(mealLogStoreProvider.notifier);
    await store.logNow('menemen');
    await store.logNow('menemen');
    store.remove((await logs()).first);

    expect(await logs(), hasLength(1));
  });
}
