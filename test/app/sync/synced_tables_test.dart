import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/sync/synced_tables.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/sync/sync_row.dart';
import 'package:nush/core/sync/synced_table.dart';

/// One row of each table, as the server sends it.
const Map<String, SyncRow> _rows = {
  'favorites': {'recipe_id': 'shah-plov'},
  'pantry_items': {
    'ingredient_id': 'eggs',
    'is_low': true,
    'added_at': '2026-12-20T08:00:00.000Z',
    'place': 'freezer',
  },
  'basket_recipes': {
    'recipe_id': 'menemen',
    'servings': 2,
    'ingredient_ids': ['eggs', 'tomato'],
    'bought_ids': ['eggs'],
  },
  'basket_own_items': {
    'name': 'Süd',
    'amount': 1,
    'unit': 'litre',
    'is_bought': false,
  },
  'own_meals': {
    'id': 'oats',
    'name': 'Bananlı yulaf',
    'servings': 1,
    'lines': [
      {'ingredient_id': 'oats', 'amount': 60},
    ],
    'is_hidden': false,
    'is_estimate': false,
  },
  'own_recipes': {
    'id': 'k3x9',
    'name': 'Nənəmin qutabı',
    'kitchen_id': 'az',
    'photo': 'k3x9-1.jpg',
    'category': 'hearty',
    'difficulty': 'medium',
    'time_minutes': 45,
    'servings': 4,
    'lines': [
      {'ingredient_id': 'flour', 'amount': 300},
    ],
    'steps': [
      {'text': 'Xəmiri yoğur.', 'timer_minutes': 20},
      {'text': 'Sacda bişir.', 'timer_minutes': null},
    ],
    'visibility': 'followers',
    'remix_of': 'shah-plov',
    'remix_handle': null,
    'is_hidden': false,
  },
  'meal_logs': {
    'id': '2026-12-18/lunch/menemen/1.0/1',
    'date': '2026-12-18',
    'meal': 'lunch',
    'recipe_id': 'menemen',
    'servings': 1.0,
  },
  'meal_plans': {
    'id': '2026-12-24/dinner/own:oats/1.5/1',
    'date': '2026-12-24',
    'meal': 'dinner',
    'recipe_id': 'own:oats',
    'servings': 1.5,
  },
  'daily_goals': {'nutrient': 'calories', 'amount': 1800},
};

void main() {
  late ProviderContainer app;
  late List<SyncedTable> tables;

  setUp(() {
    app = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [localStoreProvider.overrideWithValue(MemoryLocalStore())],
    );
    tables = app.read(syncedTablesProvider);
  });

  test('every table has a sample row here', () {
    expect({for (final table in tables) table.name}, _rows.keys.toSet());
  });

  test('a row from the server comes back the same after saving', () async {
    for (final table in tables) {
      final row = _rows[table.name]!;
      await table.ready();
      table.replace([row]);
      await table.ready();

      expect(table.rows, [row], reason: table.name);
    }
  });

  test('columns this app does not know are left out', () {
    for (final table in tables) {
      final row = _rows[table.name]!;

      expect(table.clean({...row, 'added_later': 1}), row, reason: table.name);
    }
  });

  test('a row this app cannot read is skipped', () {
    for (final table in tables) {
      expect(table.clean({'nothing': 'here'}), isNull, reason: table.name);
    }
  });
}
