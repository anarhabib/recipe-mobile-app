/// One JSON object, as `jsonDecode` returns it.
typedef Json = Map<String, Object?>;

/// A three-language text, as the server stores it.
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
    'allergens': <String>[],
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

/// A valid answer of the server: one kitchen, one ingredient, one recipe.
Json seedJson({Json? ingredient}) {
  return {
    'kitchens': [
      {
        'id': 'az',
        'name': textJson('Azerbaijani'),
        'short_name': textJson('Azerbaijani'),
      },
    ],
    'ingredients': [ingredient ?? ingredientJson()],
    'recipes': [recipeJson()],
  };
}
