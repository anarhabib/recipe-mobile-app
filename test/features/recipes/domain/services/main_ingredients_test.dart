import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/entities/sold_as.dart';
import 'package:mise/features/recipes/domain/services/main_ingredients.dart';

import '../recipe_builders.dart';

RecipeIngredient _line(
  IngredientIcon icon,
  double amount, {
  double gramsPerUnit = 1,
  SoldAs? sold,
}) {
  return RecipeIngredient(
    ingredient: testIngredient(
      gramsPerUnit: gramsPerUnit,
      sold: sold,
    ).copyWith(icon: icon),
    amount: amount,
  );
}

void main() {
  test('the heaviest come first, each icon once, without water', () {
    final recipe = testRecipe(
      ingredients: [
        _line(.water, 900, sold: const NeverSold()),
        _line(.rice, 100),
        _line(.egg, 4, gramsPerUnit: 50),
        _line(.rice, 90),
        _line(.bread, 80),
        _line(.bottle, 10),
      ],
    );

    expect(MainIngredients.iconsOf(recipe), [
      IngredientIcon.egg,
      IngredientIcon.rice,
      IngredientIcon.bread,
    ]);
  });
}
