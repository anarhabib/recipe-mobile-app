import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/data/dtos/ingredient_dto.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

import '../seed_fixture.dart';

void main() {
  test('toEntity maps the unit, nutrition and color', () {
    final ingredient = IngredientDto.fromJson(ingredientJson()).toEntity();

    expect(ingredient.id, 'thin-lavash');
    expect(ingredient.name.resolve('en'), 'Thin lavash');
    expect(ingredient.unit, IngredientUnit.sheet);
    expect(ingredient.gramsPerUnit, 50);
    expect(ingredient.color, 0xFFE8C89A);
    expect(ingredient.icon, IngredientIcon.bread);
    expect(
      ingredient.nutritionPer100g,
      const Nutrition(
        calories: 275,
        protein: 9.1,
        carbs: 55.7,
        fat: 1.2,
        fiber: 2.2,
      ),
    );
  });

  test('an unknown unit throws a FormatException', () {
    final dto = IngredientDto.fromJson(ingredientJson(unit: 'cup'));

    expect(dto.toEntity, throwsFormatException);
  });

  test('an unknown icon throws a FormatException', () {
    final dto = IngredientDto.fromJson({...ingredientJson(), 'icon': 'pizza'});

    expect(dto.toEntity, throwsFormatException);
  });

  test('a bad color throws a FormatException', () {
    final dto = IngredientDto.fromJson({...ingredientJson(), 'color': 'red'});

    expect(dto.toEntity, throwsFormatException);
  });
}
