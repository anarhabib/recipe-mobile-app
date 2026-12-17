import 'package:flutter_test/flutter_test.dart';

import 'seed_json.dart';

/// Shah plov as `design/screens/Recipe.dc.html` and `Cook.dc.html` show it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Json plov;

  setUpAll(() async {
    final recipes = listOf(await loadSeed(), 'recipes');

    plov = recipes.singleWhere((recipe) => recipe['id'] == 'shah-plov');
  });

  test('is Azerbaijani, 75 min, medium, for 4 servings', () {
    expect(plov['kitchen_id'], 'az');
    expect(plov['time_minutes'], 75);
    expect(plov['difficulty'], 'medium');
    expect(plov['servings'], 4);
  });

  test('has the 8 ingredients from the design', () {
    final amounts = {
      for (final line in listOf(plov, 'ingredients'))
        line['ingredient_id']: numberOf(line, 'amount'),
    };

    expect(amounts, {
      'basmati-rice': 400,
      'lamb-shoulder': 500,
      'ghee': 80,
      'dried-apricots': 100,
      'chestnuts': 120,
      'golden-raisins': 60,
      'saffron': 0.5,
      'thin-lavash': 2,
    });
  });

  test('has the 6 timed steps from the design', () {
    final steps = listOf(plov, 'steps');
    final minutes = steps.map((step) => (step['timer_seconds']! as int) / 60);

    expect(minutes, [30, 7, 3, 15, 5, 40]);
  });
}
