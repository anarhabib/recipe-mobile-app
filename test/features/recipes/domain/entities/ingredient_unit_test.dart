import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/ingredient_unit.dart';

void main() {
  test('fromCode finds the value written in the data', () {
    expect(IngredientUnit.fromCode('tbsp'), IngredientUnit.tablespoon);
  });

  test('fromCode gives null for an unknown code', () {
    expect(IngredientUnit.fromCode('spoon'), isNull);
  });

  test('every code is different', () {
    final codes = IngredientUnit.values.map((value) => value.code);

    expect(codes.toSet(), hasLength(IngredientUnit.values.length));
  });
}
