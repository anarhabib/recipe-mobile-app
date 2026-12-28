import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/services/serving_scaler.dart';

void main() {
  group('ServingScaler.scale', () {
    test('keeps the amount for the same servings', () {
      expect(ServingScaler.scale(400, from: 6, to: 6), 400);
    });

    test('scales up and down in proportion', () {
      expect(ServingScaler.scale(400, from: 4, to: 8), 800);
      expect(ServingScaler.scale(400, from: 4, to: 2), 200);
      expect(ServingScaler.scale(7, from: 6, to: 4), closeTo(4.667, 0.001));
    });
  });

  group('ServingScaler.rounded', () {
    test('rounds grams of 2 or more to a whole gram', () {
      expect(ServingScaler.rounded(66.67, IngredientUnit.gram), 67);
      expect(ServingScaler.rounded(2.4, IngredientUnit.gram), 2);
    });

    test('keeps one decimal below 2 g', () {
      expect(ServingScaler.rounded(0.5, IngredientUnit.gram), 0.5);
      expect(ServingScaler.rounded(1.25, IngredientUnit.gram), 1.3);
      expect(ServingScaler.rounded(0.3, IngredientUnit.gram), 0.3);
    });

    test('never rounds grams down to zero', () {
      // A pinch of saffron for one serving of Shah plov (0.5 g for 6).
      expect(ServingScaler.rounded(0.0833, IngredientUnit.gram), 0.1);
      expect(ServingScaler.rounded(0.01, IngredientUnit.gram), 0.1);
    });

    test('rounds counted units to the nearest quarter', () {
      expect(ServingScaler.rounded(4.667, IngredientUnit.sheet), 4.75);
      expect(ServingScaler.rounded(1.8, IngredientUnit.piece), 1.75);
      expect(ServingScaler.rounded(1.3, IngredientUnit.tablespoon), 1.25);
      expect(ServingScaler.rounded(2, IngredientUnit.clove), 2);
    });

    test('keeps a small part of a tablespoon to a quarter teaspoon', () {
      expect(
        ServingScaler.rounded(0.33, IngredientUnit.tablespoon),
        closeTo(4 / 12, 0.001),
      );
    });

    test('never rounds counted units down to zero', () {
      // One onion for 12 servings, cooked for one.
      expect(ServingScaler.rounded(0.0833, IngredientUnit.piece), 0.25);
    });

    test('keeps zero at zero', () {
      expect(ServingScaler.rounded(0, IngredientUnit.gram), 0);
      expect(ServingScaler.rounded(0, IngredientUnit.piece), 0);
    });
  });

  group('ServingScaler.scaledAmount', () {
    test('scales, then rounds', () {
      expect(
        ServingScaler.scaledAmount(7, IngredientUnit.sheet, from: 6, to: 4),
        4.75,
      );
      expect(
        ServingScaler.scaledAmount(400, IngredientUnit.gram, from: 6, to: 1),
        67,
      );
    });
  });
}
