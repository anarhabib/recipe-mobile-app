import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:nush/features/recipes/domain/services/kitchen_measure.dart';

void main() {
  group('KitchenMeasure.of', () {
    double teaspoons(double amount, IngredientUnit unit, [String? id]) {
      final measure = KitchenMeasure.of(amount, unit, ingredientId: id);

      return (measure as TeaspoonMeasure).count;
    }

    test('says a third of a tablespoon in teaspoons', () {
      expect(teaspoons(0.33, IngredientUnit.tablespoon), closeTo(1, 0.02));
      expect(teaspoons(0.67, IngredientUnit.tablespoon), closeTo(2, 0.02));
    });

    test('keeps halves and quarters of a tablespoon', () {
      for (final amount in [0.25, 0.5, 0.75, 1.0, 2.5]) {
        expect(
          KitchenMeasure.of(amount, IngredientUnit.tablespoon),
          isA<UnitMeasure>(),
        );
      }
    });

    test('measures a little salt in teaspoons', () {
      expect(teaspoons(3, IngredientUnit.gram, 'salt'), 0.5);
    });

    test('calls a very little salt, and saffron, a pinch', () {
      expect(
        KitchenMeasure.of(0.5, IngredientUnit.gram, ingredientId: 'salt'),
        isA<PinchMeasure>(),
      );
      expect(
        KitchenMeasure.of(0.4, IngredientUnit.gram, ingredientId: 'saffron'),
        isA<PinchMeasure>(),
      );
    });

    test('leaves grams from 5 g and unknown ingredients', () {
      for (final (grams, id) in [(5.0, 'salt'), (3.0, 'sumac'), (3.0, null)]) {
        expect(
          KitchenMeasure.of(grams, IngredientUnit.gram, ingredientId: id),
          isA<UnitMeasure>(),
        );
      }
    });
  });
}
