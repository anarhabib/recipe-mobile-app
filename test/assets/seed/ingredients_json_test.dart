import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/l10n/search_key.dart';
import 'package:mise/features/recipes/data/dtos/ingredient_dto.dart';

import 'believable_nutrition.dart';
import 'seed_json.dart';

/// Foods whose calories USDA doesn't count as 4 per gram of protein and carbs
/// and 9 per gram of fat.
const _otherCalories = {
  'allspice': 'spices have their own, lower factors',
  'baking-powder': 'most of its carbs give no energy',
  'cloves': 'spices have their own, lower factors',
  'cocoa': 'cocoa has its own, much lower factors',
  'dried-dill': 'spices have their own, lower factors',
  'rose-hips': 'USDA counts its fiber like other carbs',
  'vanilla-extract': 'a third of it is alcohol',
  'wheat-bran': 'much of it passes through undigested',
};

/// USDA measured 0.1 g of protein next to 99.98 g of fat.
const _pureOil = 'flaxseed-oil';

void main() {
  late List<Json> ingredients;
  late List<Json> recipeIngredients;

  setUpAll(() async {
    ingredients = await loadMoreIngredients();
    recipeIngredients = listOf(await loadSeed(), 'ingredients');
  });

  test('no id is there twice, also not among the recipes', () {
    final ids = [
      for (final item in [...recipeIngredients, ...ingredients]) item['id'],
    ];

    expect(ids.toSet(), hasLength(ids.length));
  });

  test('every name is filled in and belongs to one ingredient', () {
    for (final language in ['az', 'ru', 'en']) {
      final owners = <String, Object?>{};

      for (final item in [...recipeIngredients, ...ingredients]) {
        final name = (item['name']! as Json)[language]! as String;
        final key = searchKey(name);

        expect(key, isNotEmpty, reason: '${item['id']}');
        expect(owners, isNot(contains(key)), reason: '$name: ${item['id']}');
        owners[key] = item['id'];
      }
    }
  });

  test('the app can read every ingredient, with its health facts', () {
    for (final item in ingredients) {
      final ingredient = IngredientDto.fromJson(item).toEntity();

      expect(ingredient.healthPer100g, isNotNull, reason: ingredient.id);
    }
  });

  test('every ingredient names its USDA food', () {
    for (final item in ingredients) {
      expect(item['usda_id'], isA<int>(), reason: '${item['id']}');
      expect(item['usda_food'], isNotEmpty, reason: '${item['id']}');
    }
  });

  test('approximate ones say in SOURCES.md why they take that food', () {
    final sources = File('assets/seed/SOURCES.md').readAsStringSync();
    final approximate = ingredients.where((it) => it['approximate'] == true);

    expect(approximate, isNotEmpty);
    for (final item in approximate) {
      expect(sources, contains('(`${item['id']}`) | ${item['usda_id']} |'));
      // The weight of one plum isn't the weight of one alça.
      expect(item['unit'], 'g', reason: '${item['id']}');
    }
  });

  test('nutrition per 100 g is believable', () {
    for (final item in ingredients) {
      expectBelievableNutrition(
        item,
        checksCalories: !_otherCalories.containsKey(item['id']),
        mostInTotal: item['id'] == _pureOil ? 100.1 : 100,
      );
    }
  });
}
