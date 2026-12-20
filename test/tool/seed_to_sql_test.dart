import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/seed_to_sql.dart';

void main() {
  test('supabase/seed.sql is made from the current seed', () {
    final seed = File('assets/seed/recipes.json').readAsStringSync();
    final more = File('assets/seed/ingredients.json').readAsStringSync();
    final sql = File('supabase/seed.sql').readAsStringSync();

    expect(
      // Git on Windows may change the line ends.
      sql.replaceAll('\r\n', '\n'),
      seedToSql(seed, moreIngredients: more).replaceAll('\r\n', '\n'),
      reason: 'Run: dart run tool/seed_to_sql.dart',
    );
  });
}
