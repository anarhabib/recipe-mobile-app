import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/data/dtos/sold_dto.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';

import 'believable_nutrition.dart';
import 'seed_json.dart';

const _units = {'g', 'piece', 'sheet', 'tbsp', 'clove'};
const _difficulties = {'easy', 'medium', 'hard'};
const _diets = {'halal', 'vegetarian', 'gluten_free'};
const _categories = {
  'bowl',
  'breakfast',
  'fast-food',
  'hearty',
  'soup',
  'sweets',
};
final _hexColor = RegExp(r'^#[0-9A-F]{6}$');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Json seed;
  late List<Json> kitchens;
  late List<Json> ingredients;
  late List<Json> recipes;

  setUpAll(() async {
    seed = await loadSeed();
    kitchens = listOf(seed, 'kitchens');
    ingredients = listOf(seed, 'ingredients');
    recipes = listOf(seed, 'recipes');
  });

  test('has 6 kitchens and 137 recipes', () {
    expect(kitchens, hasLength(6));
    expect(recipes, hasLength(137));
  });

  test('ids are unique in every list', () {
    for (final list in [kitchens, ingredients, recipes]) {
      final ids = list.map((item) => item['id']).toList();

      expect(ids.toSet(), hasLength(ids.length));
    }
  });

  test('every text is filled in for az, ru and en', () {
    final texts = localizedTexts(seed).toList();

    expect(texts, isNotEmpty);
    for (final text in texts) {
      expect(text.keys, unorderedEquals(['az', 'ru', 'en']), reason: '$text');
      for (final value in text.values) {
        expect((value! as String).trim(), isNotEmpty, reason: '$text');
      }
    }
  });

  test('every id a recipe refers to exists', () {
    final kitchenIds = kitchens.map((kitchen) => kitchen['id']).toSet();
    final ingredientIds = ingredients.map((item) => item['id']).toSet();

    for (final recipe in recipes) {
      expect(kitchenIds, contains(recipe['kitchen_id']));

      final usedIds = _ingredientIdsOf(recipe);

      expect(ingredientIds.containsAll(usedIds), isTrue, reason: '$usedIds');
      for (final step in listOf(recipe, 'steps')) {
        final stepIds = stringsOf(step, 'ingredient_ids');

        expect(usedIds.containsAll(stepIds), isTrue, reason: '$stepIds');
      }
    }
  });

  test('every ingredient is used by at least one recipe', () {
    final usedIds = recipes.expand(_ingredientIdsOf).toSet();

    for (final ingredient in ingredients) {
      expect(usedIds, contains(ingredient['id']));
    }
  });

  test('codes and colors use the known values', () {
    for (final ingredient in ingredients) {
      expect(_units, contains(ingredient['unit']));
      expect(ingredient['color'], matches(_hexColor));
      expect(IngredientIcon.fromCode(ingredient['icon']! as String), isNotNull);
    }
    for (final recipe in recipes) {
      expect(_difficulties, contains(recipe['difficulty']));
      expect(_diets.containsAll(stringsOf(recipe, 'diets')), isTrue);
      expect(
        stringsOf(recipe, 'plate_colors'),
        everyElement(matches(_hexColor)),
      );
    }
  });

  test('every recipe has known categories, and fit is never stored', () {
    for (final recipe in recipes) {
      final categories = stringsOf(recipe, 'categories');

      expect(categories, isNotEmpty, reason: '${recipe['id']}');
      expect(
        _categories.containsAll(categories),
        isTrue,
        reason: '$categories',
      );
    }
  });

  test('the app leads with fit dishes and bowls, not with menemen', () {
    final ids = [for (final recipe in recipes) recipe['id']! as String];

    expect(stringsOf(recipes.first, 'categories'), contains('bowl'));
    expect(ids.take(30), isNot(contains('menemen')));
    expect(ids.take(30), isNot(contains('red-lentil-soup')));
  });

  test('recipes have servings, a time and numbered steps', () {
    for (final recipe in recipes) {
      final steps = listOf(recipe, 'steps');
      final numbers = steps.map((step) => step['step_number']).toList();

      expect(numberOf(recipe, 'servings'), greaterThan(0));
      expect(numberOf(recipe, 'time_minutes'), greaterThan(0));
      expect(numbers, List.generate(steps.length, (index) => index + 1));
      for (final step in steps) {
        final timer = step['timer_seconds'] as int?;

        expect(timer == null || timer > 0, isTrue);
      }
    }
  });

  test('every pack size has a source in PACK_SIZES.md', () {
    final sources = File('assets/seed/PACK_SIZES.md')
        .readAsStringSync()
        // Git on Windows writes other line endings.
        .replaceAll('\r\n', '\n');

    for (final ingredient in ingredients) {
      final id = ingredient['id'];
      final sold = ingredient['sold'] as Json?;
      if (sold == null) {
        expect(sources, contains('(`$id`)\n'), reason: '$id');
        continue;
      }

      expect(SoldDto.fromJson(sold).toEntity, returnsNormally);
      final row = sources
          .split('\n')
          .singleWhere((it) => it.contains('(`$id`) |'));
      final unit = sold['unit'] ?? 'g';
      final sizes = (sold['sizes'] as List<Object?>?)?.join(', ');
      if (sizes != null) expect(row, contains(': $sizes $unit |'));
      if (unit == ingredient['unit'] && unit != 'g') {
        expect(sold['grams_per_unit'], ingredient['grams_per_unit']);
      }
    }
  });

  test('nutrition per 100 g is believable', () {
    ingredients.forEach(expectBelievableNutrition);
  });
}

Set<String> _ingredientIdsOf(Json recipe) {
  return listOf(
    recipe,
    'ingredients',
  ).map((line) => line['ingredient_id']! as String).toSet();
}
