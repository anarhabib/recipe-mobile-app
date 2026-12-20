import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/usda_values.dart';

const _foods = [
  '"fdc_id","data_type","description"',
  '"7","sr_legacy_food","Peaches, yellow, raw"',
];

void main() {
  test('takes the values and turns sodium into salt', () {
    final ingredient = _fill({
      '1008': 41.6,
      '1003': 0.914,
      '1005': 10,
      '1004': 0.25,
      '1079': 1.5,
      '1258': 0.019,
      '2000': 8.39,
      '1093': 400,
    });

    expect(ingredient, {
      'id': 'peach',
      'calories_per_100g': 42,
      'protein': 0.91,
      'carbs': 10,
      'fat': 0.25,
      'fiber': 1.5,
      'saturates': 0.02,
      'sugars': 8.39,
      'salt': 1,
      'usda_id': 7,
      'usda_food': 'Peaches, yellow, raw',
    });
  });

  test('counts the worst case for a missing value and says so', () {
    final ingredient = _fill({
      '1008': 42,
      '1003': 1,
      '1005': 10,
      '1004': 2,
      '1079': 1.5,
      '1093': 0,
    });

    expect(ingredient['sugars'], 8.5);
    expect(ingredient['saturates'], 2);
    expect(ingredient['assumed'], ['sugars', 'saturates']);
  });

  test('nothing is assumed about sugar in food without carbs', () {
    final ingredient = _fill({
      '1008': 100,
      '1003': 20,
      '1005': 0,
      '1004': 0,
      '1093': 50,
    });

    expect(ingredient['sugars'], 0);
    expect(ingredient, isNot(contains('assumed')));
  });

  test('an unknown food stops the tool', () {
    expect(() => _fill({}), throwsFormatException);
  });
}

/// The peach after the tool has run with these [nutrients], by USDA number.
Map<String, Object?> _fill(Map<String, num> nutrients) {
  final json = withUsdaValues(
    '{"version": 1, "ingredients": [{"id": "peach", "usda_id": 7}]}',
    foods: _foods,
    nutrients: [
      '"id","fdc_id","nutrient_id","amount","data_points"',
      for (final MapEntry(:key, :value) in nutrients.entries)
        '"1","7","$key","$value","1"',
    ],
  );
  final ingredients =
      (jsonDecode(json) as Map<String, Object?>)['ingredients']!
          as List<Object?>;

  return {...ingredients.single! as Map<String, Object?>}
    ..removeWhere((_, value) => value == null);
}
