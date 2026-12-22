import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/stories/domain/entities/recipe_story.dart';

import '../../recipes/domain/recipe_builders.dart';

RecipeStory _story(List<String> ingredients) {
  return RecipeStory.of(
    testRecipe(
      servings: 2,
      ingredients: [
        for (final id in ingredients)
          RecipeIngredient(ingredient: testIngredient(id: id), amount: 125),
      ],
    ),
    kitchen: testKitchen('az'),
  );
}

void main() {
  test('names three ingredients, counts the rest, and shows a serving', () {
    final story = _story(['rice', 'lamb', 'saffron', 'butter', 'salt']);

    expect(story.ingredients.map((name) => name.en), [
      'rice',
      'lamb',
      'saffron',
    ]);
    expect(story.moreIngredients, 2);
    // 625 g at 100 kcal and 10 g protein per 100 g, for 2 servings.
    expect(story.calories, 313);
    expect(story.protein, 31);
  });

  test('a short recipe has nothing more', () {
    final story = _story(['rice', 'lamb']);

    expect(story.ingredients, hasLength(2));
    expect(story.moreIngredients, 0);
  });
}
