import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';

void main() {
  test('fromCode finds the value written in the data', () {
    expect(RecipeCategory.fromCode('soup'), RecipeCategory.soup);
  });

  test('fromCode gives null for an unknown code', () {
    expect(RecipeCategory.fromCode('fit'), isNull);
  });

  test('every code is different', () {
    final codes = RecipeCategory.values.map((value) => value.code);

    expect(codes.toSet(), hasLength(RecipeCategory.values.length));
  });
}
