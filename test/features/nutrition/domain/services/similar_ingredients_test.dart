import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/services/similar_ingredients.dart';

void main() {
  List<OwnMealLine> lines(List<String> ids) {
    return [for (final id in ids) OwnMealLine(ingredientId: id, amount: 10)];
  }

  test('marks a photo food beside a similar one of ours, both ways', () {
    final marks = SimilarIngredients.between(
      lines(['minced-beef', 'onion', 'minced-lamb']),
      photo: lines(['minced-beef', 'onion']),
      ours: lines(['minced-lamb', 'onion']),
    );

    expect(marks, {'minced-beef': 'minced-lamb', 'minced-lamb': 'minced-beef'});
  });

  test('two foods that our recipe has are not marked', () {
    final marks = SimilarIngredients.between(
      lines(['rice-flour', 'flour']),
      photo: lines(['flour']),
      ours: lines(['rice-flour', 'flour']),
    );

    expect(marks, isEmpty);
  });

  test('the marks go when one of the two is removed', () {
    final marks = SimilarIngredients.between(
      lines(['minced-lamb']),
      photo: lines(['minced-beef']),
      ours: lines(['minced-lamb']),
    );

    expect(marks, isEmpty);
  });
}
