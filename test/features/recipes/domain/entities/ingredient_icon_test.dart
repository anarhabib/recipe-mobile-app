import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_icon.dart';

void main() {
  test('fromCode finds known codes only', () {
    expect(IngredientIcon.fromCode('leafy-green'), IngredientIcon.leafyGreen);
    expect(IngredientIcon.fromCode('pizza'), isNull);
  });

  test('every icon has a drawing, and every drawing is used', () {
    final files = Directory('assets/icons/ingredients')
        .listSync()
        .map((file) => file.uri.pathSegments.last)
        .where((name) => name.endsWith('.svg'));

    expect(
      files,
      unorderedEquals([
        for (final icon in IngredientIcon.values) '${icon.code}.svg',
      ]),
    );
  });
}
