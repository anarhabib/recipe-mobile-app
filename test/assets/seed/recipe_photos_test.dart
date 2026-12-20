import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'seed_json.dart';

const _photoFolder = 'assets/images/recipes';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<Json> recipes;
  late String credits;

  setUpAll(() async {
    recipes = listOf(await loadSeed(), 'recipes');
    credits = File('$_photoFolder/CREDITS.md').readAsStringSync();
  });

  test('every recipe has its own photo next to the credits', () {
    for (final recipe in recipes) {
      final image = recipe['image'];

      expect(image, '${recipe['id']}.jpg');
      expect(File('$_photoFolder/$image').existsSync(), isTrue);
    }
  });

  test('every photo has a row in CREDITS.md', () {
    for (final recipe in recipes) {
      expect(credits, contains('| ${recipe['id']}.jpg |'));
    }
  });
}
