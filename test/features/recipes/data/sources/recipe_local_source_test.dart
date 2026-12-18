import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mise/features/recipes/data/sources/recipe_local_source.dart';

import '../seed_fixture.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reads the real seed file from the app bundle', () async {
    final seed = await RecipeLocalSource().loadSeed();

    expect(seed.version, 1);
    expect(seed.kitchens, hasLength(5));
    expect(seed.ingredients, hasLength(53));
    expect(seed.recipes, hasLength(10));
  });

  test('a file that is not JSON throws a FormatException', () {
    final source = RecipeLocalSource(bundle: FakeSeedBundle('{not json'));

    expect(source.loadSeed, throwsFormatException);
  });

  test('a JSON list instead of an object throws a FormatException', () {
    final source = RecipeLocalSource(bundle: FakeSeedBundle.json(<Object?>[]));

    expect(source.loadSeed, throwsFormatException);
  });

  test('a wrong shape throws CheckedFromJsonException', () {
    final json = {...seedJson(), 'version': 'one'};
    final source = RecipeLocalSource(bundle: FakeSeedBundle.json(json));

    expect(source.loadSeed, throwsA(isA<CheckedFromJsonException>()));
  });
}
