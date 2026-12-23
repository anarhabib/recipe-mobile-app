import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/difficulty.dart';

void main() {
  test('fromCode finds the value written in the data', () {
    expect(Difficulty.fromCode('medium'), Difficulty.medium);
  });

  test('fromCode gives null for an unknown code', () {
    expect(Difficulty.fromCode('tricky'), isNull);
  });

  test('every code is different', () {
    final codes = Difficulty.values.map((value) => value.code);

    expect(codes.toSet(), hasLength(Difficulty.values.length));
  });
}
