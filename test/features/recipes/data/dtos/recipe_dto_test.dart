import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:mise/features/recipes/data/dtos/recipe_dto.dart';
import 'package:mise/features/recipes/domain/entities/diet.dart';
import 'package:mise/features/recipes/domain/entities/difficulty.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';

import '../seed_fixture.dart';

void main() {
  final lavash = IngredientDto.fromJson(ingredientJson()).toEntity();
  final ingredientsById = {lavash.id: lavash};

  test('toEntity maps codes and colors and finds the ingredients', () {
    final recipe = RecipeDto.fromJson(recipeJson()).toEntity(ingredientsById);

    expect(recipe.id, 'test-wrap');
    expect(recipe.kitchenId, 'az');
    expect(recipe.categories, {RecipeCategory.breakfast});
    expect(recipe.difficulty, Difficulty.easy);
    expect(recipe.diets, {Diet.glutenFree});
    expect(recipe.plateColors, [0xFFF4EBD3]);
    expect(recipe.ingredients.single.ingredient, lavash);
    expect(recipe.ingredients.single.amount, 1);
    expect(recipe.steps.single.timer, const Duration(seconds: 90));
  });

  test('the photo name carries its version', () {
    Recipe read(Json photo) =>
        RecipeDto.fromJson({...recipeJson(), ...photo})
            .toEntity(ingredientsById);

    final replaced = read({'image': 'wrap.jpg', 'photo_version': 2});
    expect(replaced.image, 'wrap.jpg?v=2');
    expect(replaced.photoFile, 'wrap.jpg');
    expect(read({'image': 'wrap.jpg'}).image, 'wrap.jpg');
    expect(read({'photo_version': 2}).image, isNull);
  });

  test('an unknown difficulty, diet or category throws', () {
    final badDifficulty = RecipeDto.fromJson(recipeJson(difficulty: 'chef'));
    final badDiet = RecipeDto.fromJson(recipeJson(diet: 'keto'));
    final badCategory = RecipeDto.fromJson(recipeJson(category: 'fit'));

    expect(
      () => badDifficulty.toEntity(ingredientsById),
      throwsFormatException,
    );
    expect(() => badDiet.toEntity(ingredientsById), throwsFormatException);
    expect(() => badCategory.toEntity(ingredientsById), throwsFormatException);
  });

  test('an unknown ingredient id throws a FormatException', () {
    final dto = RecipeDto.fromJson(recipeJson());

    expect(() => dto.toEntity({}), throwsFormatException);
  });
}
