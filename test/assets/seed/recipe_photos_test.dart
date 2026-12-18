import 'dart:io';

import 'package:flutter/services.dart';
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

  test('every recipe has its own photo in the asset bundle', () async {
    for (final recipe in recipes) {
      final image = recipe['image'];

      expect(image, '$_photoFolder/${recipe['id']}.jpg');
      // Loading from the bundle also proves pubspec.yaml lists the folder.
      final bytes = await rootBundle.load(image! as String);
      expect(bytes.lengthInBytes, greaterThan(0), reason: '$image');
    }
  });

  test('every photo has a row in CREDITS.md', () {
    for (final recipe in recipes) {
      expect(credits, contains('| ${recipe['id']}.jpg |'));
    }
  });
}
