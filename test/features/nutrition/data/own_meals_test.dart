import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/sync/synced_tables.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/own_meals.dart';
import 'package:mise/features/nutrition/data/own_meals_table.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';

void main() {
  const oats = OwnMeal(
    id: 'oats',
    name: 'Bananlı yulaf',
    lines: [
      OwnMealLine(ingredientId: 'oats', amount: 60),
      OwnMealLine(ingredientId: 'banana', amount: 1),
    ],
  );
  const bread = OwnMeal(id: 'bread', name: 'Pendir-çörək', servings: 2);

  ProviderContainer startApp([MemoryLocalStore? phone]) {
    return ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone ?? MemoryLocalStore()),
      ],
    );
  }

  OwnMealsTable tableOf(ProviderContainer app) {
    return app.read(syncedTablesProvider).whereType<OwnMealsTable>().single;
  }

  test('a new meal comes first, a changed one keeps its place', () {
    final app = startApp();
    app.read(ownMealsProvider.notifier)
      ..save(oats)
      ..save(bread)
      ..save(oats.copyWith(servings: 3));

    expect(app.read(ownMealsProvider), [bread, oats.copyWith(servings: 3)]);
  });

  test('a hidden meal stays for the diary', () {
    final app = startApp();
    app.read(ownMealsProvider.notifier)
      ..save(oats)
      ..hide('oats');

    expect(app.read(ownMealsProvider).single.isHidden, isTrue);
  });

  test('the meals are read back after a restart', () {
    final phone = MemoryLocalStore();
    startApp(phone).read(ownMealsProvider.notifier).save(oats);

    expect(phone.read(StoreKey.ownMeals), contains('"ingredient_id":"oats"'));
    expect(startApp(phone).read(ownMealsProvider), [oats]);
  });

  test('unreadable saved meals give an empty list', () {
    final phone = MemoryLocalStore({StoreKey.ownMeals: 'not json'});

    expect(startApp(phone).read(ownMealsProvider), isEmpty);
  });

  test('two new ids are never the same', () {
    final meals = startApp().read(ownMealsProvider.notifier);

    expect(meals.newId(), isNot(meals.newId()));
    expect(meals.newId().length, lessThanOrEqualTo(40));
  });

  group('in the account', () {
    test('a meal goes there and comes back the same', () {
      final app = startApp();
      final table = tableOf(app);
      app.read(ownMealsProvider.notifier)
        ..save(oats)
        ..save(bread);

      final rows = table.rows;
      expect(rows.first['id'], 'oats');
      expect(rows.first['lines'], [
        {'ingredient_id': 'oats', 'amount': 60.0},
        {'ingredient_id': 'banana', 'amount': 1.0},
      ]);

      final other = startApp();
      tableOf(other).replace(rows);
      expect(other.read(ownMealsProvider), [bread, oats]);
    });

    test('a row this app can not read is left out', () {
      final table = tableOf(startApp());

      expect(table.clean({'id': 'x', 'name': 'X'}), isNull);
      expect(
        table.clean({
          'id': 'x',
          'name': 'X',
          'servings': 1,
          'lines': [
            {'ingredient_id': 'oats', 'grams': 60},
          ],
          'is_hidden': false,
        }),
        isNull,
      );
    });
  });

  test('a meal from a photo stays an estimate, also in the account', () {
    final app = startApp();
    final guess = oats.copyWith(isEstimate: true);
    app.read(ownMealsProvider.notifier).save(guess);
    final table = tableOf(app);
    final row = table.rows.single;
    expect(row['is_estimate'], isTrue);

    // Rows that an older version of the app saved don't have the column.
    expect(
      table.clean({...row}..remove('is_estimate'))?['is_estimate'],
      isFalse,
    );
    app.read(ownMealsProvider.notifier).replaceAll(const []);
    table.replace([row]);
    expect(app.read(ownMealsProvider), [guess]);
  });
}
