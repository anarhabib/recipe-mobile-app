import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';

import '../../recipes/domain/recipe_builders.dart';

void main() {
  test('shows one serving of the recipe, rounded', () {
    // 250 g at 100 kcal and 10 g protein per 100 g, for 2 servings.
    final recipe = testRecipe(
      servings: 2,
      ingredients: [
        RecipeIngredient(ingredient: testIngredient(), amount: 250),
      ],
    );

    final story = CookedStory.of(
      recipe,
      kitchen: testKitchen('az'),
      day: DateTime(2026, 12, 18, 20, 45),
    );

    expect(story.calories, 125);
    expect(story.protein, 13);
    expect(story.minutes, 30);
    expect(story.dish.en, 'test-recipe');
    expect(story.kitchen.en, 'az');
  });

  test('keeps only the day it was cooked', () {
    final story = CookedStory.of(
      testRecipe(),
      kitchen: testKitchen('az'),
      day: DateTime(2026, 12, 18, 20, 45),
    );

    expect(story.day, DateTime(2026, 12, 18));
  });
}
