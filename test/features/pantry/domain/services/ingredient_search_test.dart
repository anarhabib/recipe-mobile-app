import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/pantry/domain/services/ingredient_search.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

import '../../../../app/seeded_recipe_repository.dart';

void main() {
  late List<Ingredient> all;

  setUpAll(() async {
    final result = await seededRecipeRepository().ingredients();
    all = switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  });

  List<String> find(String query, {String languageCode = 'az'}) {
    return [
      for (final ingredient in IngredientSearch.find(
        all,
        query: query,
        languageCode: languageCode,
      ))
        ingredient.name.resolve(languageCode),
    ];
  }

  test('gives every ingredient in alphabetical order without a query', () {
    final names = find('');

    expect(names, hasLength(all.length));
    expect(names.first, 'Avokado');
    expect(names.last, 'Zirə');
  });

  test('finds by the start of a word', () {
    expect(find('yag'), [
      'Əridilmiş yağ',
      'Kərə yağı',
      'Küncüt yağı',
      'Quyruq yağı',
      'Zeytun yağı',
    ]);
    expect(find('xyz'), isEmpty);
  });

  test('finds a name typed in another language', () {
    expect(find('соль'), ['Duz']);
    expect(find('düyü', languageCode: 'en'), contains('Basmati rice'));
  });
}
