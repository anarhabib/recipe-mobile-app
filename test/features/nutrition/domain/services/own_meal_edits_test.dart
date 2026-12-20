import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';

void main() {
  const meal = OwnMeal(id: 'meal', name: 'Yulaf');

  test('adds a new ingredient at the end', () {
    final first = OwnMealEdits.withLine(meal, 'oats', 60);
    final second = OwnMealEdits.withLine(first, 'milk', 200);

    expect(second.lines, const [
      OwnMealLine(ingredientId: 'oats', amount: 60),
      OwnMealLine(ingredientId: 'milk', amount: 200),
    ]);
  });

  test('never lists an ingredient twice', () {
    final first = OwnMealEdits.withLine(meal, 'oats', 60);
    final changed = OwnMealEdits.withLine(
      OwnMealEdits.withLine(first, 'milk', 200),
      'oats',
      80,
    );

    expect(
      changed.lines.first,
      const OwnMealLine(ingredientId: 'oats', amount: 80),
    );
    expect(changed.lines, hasLength(2));
  });

  test('takes an ingredient out', () {
    final withOats = OwnMealEdits.withLine(meal, 'oats', 60);

    expect(OwnMealEdits.withoutLine(withOats, 'oats').lines, isEmpty);
  });

  test('keeps the servings between 1 and 20', () {
    expect(OwnMealEdits.withServings(meal, 0).servings, 1);
    expect(OwnMealEdits.withServings(meal, 3).servings, 3);
    expect(OwnMealEdits.withServings(meal, 99).servings, 20);
  });

  test('needs a name and an ingredient to save', () {
    final withOats = OwnMealEdits.withLine(meal, 'oats', 60);

    expect(OwnMealEdits.canSave(meal), isFalse);
    expect(OwnMealEdits.canSave(withOats), isTrue);
    expect(OwnMealEdits.canSave(withOats.copyWith(name: '  ')), isFalse);
  });

  test('steps grams by 10 and pieces by 1, within limits', () {
    expect(OwnMealEdits.firstAmount(IngredientUnit.gram), 100);
    expect(OwnMealEdits.firstAmount(IngredientUnit.piece), 1);
    expect(OwnMealEdits.step(IngredientUnit.gram), 10);
    expect(OwnMealEdits.clampAmount(IngredientUnit.gram, 0), 5);
    expect(OwnMealEdits.clampAmount(IngredientUnit.piece, 0), 1);
    expect(OwnMealEdits.clampAmount(IngredientUnit.gram, 9000), 5000);
  });
}
