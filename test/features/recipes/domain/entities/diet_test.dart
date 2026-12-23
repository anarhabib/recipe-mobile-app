import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';

void main() {
  test('fromCode finds the value written in the data', () {
    expect(Diet.fromCode('gluten_free'), Diet.glutenFree);
  });

  test('fromCode gives null for an unknown code', () {
    expect(Diet.fromCode('gluten-free'), isNull);
  });

  test('every code is different', () {
    final codes = Diet.values.map((value) => value.code);

    expect(codes.toSet(), hasLength(Diet.values.length));
  });
}
