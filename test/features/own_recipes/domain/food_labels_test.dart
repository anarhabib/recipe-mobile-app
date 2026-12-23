import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/own_recipes/domain/services/food_labels.dart';

void main() {
  test('the names of both phones count, however they are written', () {
    expect(FoodLabels.showFood({'Tableware': 0.8, 'Cuisine': 0.5}), isTrue);
    expect(FoodLabels.showFood({'structure': 0.9, 'food': 0.3}), isTrue);
  });

  test('a guess, something else or nothing is no food', () {
    expect(FoodLabels.showFood({'Food': 0.29}), isFalse);
    expect(FoodLabels.showFood({'Dog': 0.9, 'Plate': 0.9}), isFalse);
    expect(FoodLabels.showFood(const {}), isFalse);
  });
}
