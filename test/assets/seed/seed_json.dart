import 'dart:convert';
import 'dart:io';

/// One JSON object, as `jsonDecode` returns it.
typedef Json = Map<String, Object?>;

/// Reads `assets/seed/recipes.json`, the source of `supabase/seed.sql`.
Future<Json> loadSeed() async {
  final text = await File('assets/seed/recipes.json').readAsString();

  return jsonDecode(text) as Json;
}

/// Reads the ingredients that no recipe uses, from `ingredients.json`.
Future<List<Json>> loadMoreIngredients() async {
  final text = await File('assets/seed/ingredients.json').readAsString();

  return listOf(jsonDecode(text) as Json, 'ingredients');
}

/// The list of objects stored under [key], such as `recipes`.
///
/// These helpers use `!`: a missing key throws and fails the test, which is
/// exactly what a test of the seed file should do.
List<Json> listOf(Json json, String key) {
  return (json[key]! as List<Object?>).cast<Json>();
}

/// The list of strings stored under [key], such as `diets`.
List<String> stringsOf(Json json, String key) {
  return (json[key]! as List<Object?>).cast<String>();
}

/// A number stored under [key]. JSON keeps `400` as an int and `0.5` as a
/// double; [num] covers both.
num numberOf(Json json, String key) => json[key]! as num;

/// Every three-language text in [node]: each object that has an `az` key.
Iterable<Json> localizedTexts(Object? node) sync* {
  if (node is List<Object?>) {
    for (final child in node) {
      yield* localizedTexts(child);
    }
  }
  if (node is! Json) return;

  if (node.containsKey('az')) {
    yield node;

    return;
  }
  for (final child in node.values) {
    yield* localizedTexts(child);
  }
}
