import 'dart:convert';
import 'dart:io';

/// Fills in the numbers of `assets/seed/ingredients.json` from the USDA food
/// with each ingredient's `usda_id`, so nobody types a nutrition number.
///
/// 1. Download "SR Legacy" as CSV from
///    https://fdc.nal.usda.gov/download-datasets and unpack it.
/// 2. Run `dart run tool/usda_values.dart <that folder>`.
/// 3. Run `dart run tool/seed_to_sql.dart`.
void main(List<String> arguments) {
  final folder = arguments.single;
  final file = File('assets/seed/ingredients.json');

  file.writeAsStringSync(
    withUsdaValues(
      file.readAsStringSync(),
      foods: File('$folder/food.csv').readAsLinesSync(),
      nutrients: File('$folder/food_nutrient.csv').readAsLinesSync(),
    ),
  );
}

/// What we take from USDA, by its nutrient number. Everything is per 100 g:
/// grams, except the calories and the sodium, which is in milligrams.
const _nutrients = {
  '1008': 'calories',
  '1003': 'protein',
  '1005': 'carbs',
  '1004': 'fat',
  '1079': 'fiber',
  '1258': 'saturates',
  '2000': 'sugars',
  '1093': 'sodium',
};

/// Salt weighs 2.5 times as much as the sodium in it.
const _saltPerSodium = 2.5;

/// [ingredientsJson] with the values from the lines of USDA's `food.csv` and
/// `food_nutrient.csv`, one ingredient per line.
String withUsdaValues(
  String ingredientsJson, {
  required List<String> foods,
  required List<String> nutrients,
}) {
  final json = jsonDecode(ingredientsJson) as Map<String, Object?>;
  final ingredients = (json['ingredients']! as List<Object?>)
      .cast<Map<String, Object?>>();
  final names = {for (final [id, _, name, ...] in foods.map(_cells)) id: name};
  final values = _valuesOf({
    for (final ingredient in ingredients) '${ingredient['usda_id']}',
  }, nutrients);

  final lines = ingredients.map((ingredient) {
    final id = '${ingredient['usda_id']}';

    return '    ${jsonEncode(_filled(ingredient, names[id], values[id]))}';
  });

  return '{\n  "version": ${json['version']},\n  "ingredients": [\n'
      '${lines.join(',\n')}\n  ]\n}\n';
}

/// The cells of one CSV line, in which USDA puts every cell into quotes.
List<String> _cells(String line) {
  return line.substring(1, line.length - 1).split('","');
}

/// The nutrients of the foods in [ids], by food and then by name.
Map<String, Map<String, double>> _valuesOf(
  Set<String> ids,
  List<String> lines,
) {
  final values = <String, Map<String, double>>{};

  for (final [_, foodId, nutrientId, amount, ...] in lines.map(_cells)) {
    final nutrient = _nutrients[nutrientId];
    if (nutrient == null || !ids.contains(foodId)) continue;

    values.putIfAbsent(foodId, () => {})[nutrient] = double.parse(amount);
  }

  return values;
}

Map<String, Object?> _filled(
  Map<String, Object?> ingredient,
  String? food,
  Map<String, double>? values,
) {
  if (food == null || values == null) {
    throw FormatException('USDA has no such food', ingredient['id']);
  }

  final guesses = _worstCase(values);
  final assumed = guesses.keys.where((it) => !values.containsKey(it));

  return {
    for (final key in ['id', 'name', 'unit', 'grams_per_unit'])
      key: ingredient[key],
    ..._per100g({...guesses, ...values}),
    for (final key in ['food_group', 'color', 'icon', 'usda_id'])
      key: ingredient[key],
    'usda_food': food,
    if (ingredient['approximate'] == true) 'approximate': true,
    if (assumed.isNotEmpty) 'assumed': assumed.toList(),
  };
}

/// What counts where USDA has no value: no fiber, all carbs are sugar and all
/// fat is saturated. Empty for what can only be zero, such as sugar in meat.
Map<String, double> _worstCase(Map<String, double> values) {
  final carbs = values['carbs'] ?? 0;
  final fat = values['fat'] ?? 0;
  final fiber = values['fiber'] ?? 0;

  return {
    if (carbs > 0) 'fiber': 0,
    if (carbs > fiber) 'sugars': carbs - fiber,
    if (fat > 0) 'saturates': fat,
  };
}

Map<String, num> _per100g(Map<String, double> values) {
  // Every food has these five. If one is ever missing, the `!` stops the tool
  // instead of writing a wrong number.
  return {
    'calories_per_100g': values['calories']!.round(),
    'protein': _short(values['protein']!),
    'carbs': _short(values['carbs']!),
    'fat': _short(values['fat']!),
    'fiber': _short(values['fiber'] ?? 0),
    'saturates': _short(values['saturates'] ?? 0),
    'sugars': _short(values['sugars'] ?? 0),
    'salt': _short(values['sodium']! * _saltPerSodium / 1000),
  };
}

/// [value] with at most two decimals, and `7` instead of `7.0`.
num _short(double value) {
  final rounded = (value * 100).round() / 100;

  return rounded == rounded.roundToDouble() ? rounded.round() : rounded;
}
