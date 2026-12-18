import 'dart:convert';

import 'package:flutter/services.dart';

/// One JSON object, as `jsonDecode` returns it.
typedef Json = Map<String, Object?>;

/// A three-language text, as the seed stores it.
Json textJson(String english) {
  return {'az': 'az $english', 'ru': 'ru $english', 'en': english};
}

/// A valid ingredient. Each call returns a new map, so a test can change it.
Json ingredientJson({String id = 'thin-lavash', String unit = 'sheet'}) {
  return {
    'id': id,
    'name': textJson('Thin lavash'),
    'unit': unit,
    'grams_per_unit': 50,
    'calories_per_100g': 275,
    'protein': 9.1,
    'carbs': 55.7,
    'fat': 1.2,
    'fiber': 2.2,
    'color': '#E8C89A',
    'icon': 'bread',
  };
}

/// A valid recipe that uses one sheet of [ingredientJson].
Json recipeJson({
  String difficulty = 'easy',
  String diet = 'gluten_free',
  String category = 'breakfast',
}) {
  return {
    'id': 'test-wrap',
    'kitchen_id': 'az',
    'categories': [category],
    'title': textJson('Test wrap'),
    'time_minutes': 10,
    'difficulty': difficulty,
    'servings': 2,
    'diets': [diet],
    'plate_colors': ['#F4EBD3'],
    'ingredients': [
      {'ingredient_id': 'thin-lavash', 'amount': 1},
    ],
    'steps': [stepJson()],
  };
}

/// A valid step that uses the lavash, with a 90 second timer.
Json stepJson() {
  return {
    'step_number': 1,
    'tag': textJson('Prep'),
    'title': textJson('Warm the lavash'),
    'text': textJson('Warm it in a dry pan.'),
    'timer_seconds': 90,
    'ingredient_ids': ['thin-lavash'],
  };
}

/// A valid seed file with one kitchen, one ingredient and one recipe.
Json seedJson({Json? ingredient}) {
  return {
    'version': 1,
    'kitchens': [
      {
        'id': 'az',
        'name': textJson('Azerbaijani'),
        'short_name': textJson('Azeri'),
      },
    ],
    'ingredients': [ingredient ?? ingredientJson()],
    'recipes': [recipeJson()],
  };
}

/// An asset bundle that returns [text] for every file, so a test can feed
/// the app any seed file, broken or not.
class FakeSeedBundle extends CachingAssetBundle {
  new(this.text);

  /// Makes a bundle from a JSON value.
  factory json(Object? json) => FakeSeedBundle(jsonEncode(json));

  final String text;

  /// How many times the file was read.
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;

    return ByteData.sublistView(Uint8List.fromList(utf8.encode(text)));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) {
    return super.loadString(key, cache: false);
  }
}
