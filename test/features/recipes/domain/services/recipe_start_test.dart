import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';
import 'package:nush/features/recipes/domain/services/recipe_start.dart';

import '../../presentation/screens/recipe_detail_test_helpers.dart';
import '../recipe_builders.dart';

void main() {
  late Recipe plov;
  late List<String> ids;

  setUpAll(() async {
    plov = await seedRecipe('shah-plov');
    ids = [for (final line in plov.ingredients) line.ingredient.id];
  });

  test('a new recipe starts with its pantry ingredients ticked', () {
    final start = RecipeStart.of(
      plov,
      pantryIds: {ids.first, 'not-in-this-recipe'},
      basket: const [],
    );

    expect(start.haveIds, {ids.first});
    expect(start.servings, plov.servings);
    expect(start.inBasket, isFalse);
  });

  test('a recipe in the basket opens as it was added', () {
    final start = RecipeStart.of(
      plov,
      pantryIds: {ids.last},
      basket: [
        BasketEntry(
          recipeId: plov.id,
          servings: 9,
          ingredientIds: ids.sublist(2),
        ),
      ],
    );

    expect(start.haveIds, {ids[0], ids[1]});
    expect(start.servings, 9);
    expect(start.inBasket, isTrue);
  });

  test('water is not ticked just because it is never in the basket', () {
    final soup = testRecipe(
      id: 'soup',
      ingredients: [
        RecipeIngredient(ingredient: testIngredient(), amount: 100),
        RecipeIngredient(
          ingredient: testIngredient(id: 'water', sold: const SoldAs.never()),
          amount: 500,
        ),
      ],
    );
    final start = RecipeStart.of(
      soup,
      pantryIds: const {},
      basket: const [
        BasketEntry(recipeId: 'soup', servings: 1, ingredientIds: ['rice']),
      ],
    );

    expect(start.haveIds, isEmpty);
    expect(start.inBasket, isTrue);
  });

  test('a finished shopping starts from the pantry again', () {
    final start = RecipeStart.of(
      plov,
      pantryIds: {ids.last},
      basket: [
        BasketEntry(
          recipeId: plov.id,
          servings: 9,
          ingredientIds: ids,
          boughtIds: ids.toSet(),
        ),
      ],
    );

    expect(start.haveIds, {ids.last});
    expect(start.servings, plov.servings);
    expect(start.inBasket, isFalse);
  });
}
