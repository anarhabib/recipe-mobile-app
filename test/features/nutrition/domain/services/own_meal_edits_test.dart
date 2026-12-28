import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/l10n/localized_text.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_icon.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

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

  test('a swapped ingredient keeps the weight and joins its twin', () {
    Ingredient inGrams(String id) => Ingredient(
      id: id,
      name: const LocalizedText(az: 'a'),
      unit: IngredientUnit.gram,
      gramsPerUnit: 1,
      nutritionPer100g: const Nutrition(
        calories: 100,
        protein: 1,
        carbs: 1,
        fat: 1,
        fiber: 1,
      ),
      color: 0,
      icon: IngredientIcon.values.first,
    );
    final both = OwnMealEdits.withLine(
      OwnMealEdits.withLine(meal, 'sour-cream', 40),
      'mayo',
      10,
    );

    final swapped = OwnMealEdits.swapped(
      both,
      inGrams('sour-cream'),
      inGrams('mayo'),
    );

    expect(swapped.lines, const [
      OwnMealLine(ingredientId: 'mayo', amount: 50),
    ]);
  });

  test(
    'takes amounts from another list, adds what it lacks, keeps the rest',
    () {
      final plate = OwnMealEdits.withLine(
        OwnMealEdits.withLine(meal, 'rice', 40),
        'yogurt',
        30,
      );

      final ours = OwnMealEdits.withAmountsOf(plate, const [
        OwnMealLine(ingredientId: 'rice', amount: 60),
        OwnMealLine(ingredientId: 'lamb', amount: 100),
      ]);

      expect(ours.lines, const [
        OwnMealLine(ingredientId: 'rice', amount: 60),
        OwnMealLine(ingredientId: 'yogurt', amount: 30),
        OwnMealLine(ingredientId: 'lamb', amount: 100),
      ]);
    },
  );

  test('our cooking fat takes the place of the one judged from the photo', () {
    final plate = OwnMealEdits.withLine(
      OwnMealEdits.withLine(meal, 'olive-oil', 14),
      'yogurt',
      30,
    );

    final ours = OwnMealEdits.withAmountsOf(plate, const [
      OwnMealLine(ingredientId: 'butter', amount: 10),
    ]);
    final noFat = OwnMealEdits.withAmountsOf(plate, const [
      OwnMealLine(ingredientId: 'yogurt', amount: 50),
    ]);

    final ids = ours.lines.map((line) => line.ingredientId);
    expect(ids, isNot(contains('olive-oil')));
    expect(ids, containsAll(<String>['butter', 'yogurt']));
    expect(noFat.lines.map((line) => line.ingredientId), contains('olive-oil'));
  });
}
