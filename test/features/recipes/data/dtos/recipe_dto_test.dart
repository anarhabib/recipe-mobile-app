import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:nush/features/recipes/data/dtos/recipe_dto.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe_source.dart';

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

  test('gluten-free comes from the ingredients, not from the tag', () {
    Set<Diet> diets(Map<String, Object?> change) {
      final used = IngredientDto.fromJson({...ingredientJson(), ...change});

      return RecipeDto.fromJson(recipeJson())
          .toEntity({used.id: used.toEntity()})
          .diets;
    }

    expect(
      diets({
        'allergens': <String>['gluten'],
      }),
      isEmpty,
    );
    expect(
      diets({
        'may_contain': <String>['gluten'],
      }),
      isEmpty,
    );
    expect(diets({'allergens': null}), isEmpty);
    expect(
      diets({
        'allergens': <String>['something new'],
      }),
      isEmpty,
    );
  });

  test('a published recipe keeps the credit of its photo', () {
    final recipe = RecipeDto.fromJson({
      ...recipeJson(),
      'credit': {
        'title': 'Borscht',
        'source_url': 'https://example.org/photo',
        'author': 'Ann',
        'license': 'CC BY 2.0',
        'license_url': 'https://example.org/license',
      },
    }).toEntity(ingredientsById);

    expect(recipe.credit?.author, 'Ann');
    expect(recipe.credit?.source, Uri.parse('https://example.org/photo'));
  });

  test('a recipe that came with the app has no credit of its own', () {
    final recipe = RecipeDto.fromJson(recipeJson()).toEntity(ingredientsById);

    expect(recipe.credit, isNull);
  });

  test('a recipe published without a photo says so', () {
    Recipe read(Json change) =>
        RecipeDto.fromJson({...recipeJson(), ...change})
            .toEntity(ingredientsById);

    expect(read({'image': null}).hasNoPhoto, isTrue);
    expect(read({'image': 'plov.jpg'}).hasNoPhoto, isFalse);
  });

  test('reads who the recipe comes from', () {
    Recipe read(Json change) =>
        RecipeDto.fromJson({...recipeJson(), ...change})
            .toEntity(ingredientsById);

    final source = read({
      'credit_name': 'Feride Buyuran',
      'credit_url': 'https://azcookbook.com/a',
      'credit_covers': 'photo',
    }).source;

    expect(source?.name, 'Feride Buyuran');
    expect(source?.url.host, 'azcookbook.com');
    expect(source?.covers, SourceCovers.photo);
    expect(read({}).source, isNull);
    expect(() => read({'credit_name': 'X'}), throwsFormatException);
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
