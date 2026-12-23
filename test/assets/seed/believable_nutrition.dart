import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/food_group.dart';

import 'seed_json.dart';

/// Foods whose calories USDA doesn't count as 4 per gram of protein and carbs
/// and 9 per gram of fat.
const _otherCalories = {
  'allspice': 'spices have their own, lower factors',
  'baking-powder': 'most of its carbs give no energy',
  'cloves': 'spices have their own, lower factors',
  'cocoa': 'cocoa has its own, much lower factors',
  'dried-dill': 'spices have their own, lower factors',
  'rose-hips': 'USDA counts its fiber like other carbs',
  'vanilla-extract': 'a third of it is alcohol',
  'wheat-bran': 'much of it passes through undigested',
};

/// Catches typos such as 36 instead of 3.6. Calories should be close to
/// 4 per gram of protein and carbs and 9 per gram of fat (Atwater factors).
/// Fiber gives only about 2 per gram, which matters for spices and dried
/// herbs. `carbs` includes the fiber, as in USDA data.
///
/// [mostInTotal] is how many grams 100 g may add up to.
void expectBelievableNutrition(Json ingredient, {double mostInTotal = 100}) {
  final id = ingredient['id'];
  final protein = numberOf(ingredient, 'protein');
  final carbs = numberOf(ingredient, 'carbs');
  final fat = numberOf(ingredient, 'fat');
  final calories = numberOf(ingredient, 'calories_per_100g');

  final fiber = numberOf(ingredient, 'fiber');
  final atwater = 4 * protein + 4 * (carbs - fiber) + 2 * fiber + 9 * fat;
  final allowed = calories * 0.2 > 20 ? calories * 0.2 : 20;

  expect(protein + carbs + fat, lessThanOrEqualTo(mostInTotal), reason: '$id');
  expect(fiber, lessThanOrEqualTo(carbs));
  // USDA counts and our rounding differ a little. Sugar is measured apart from
  // the carbs: buttermilk has 0.57 g more of it.
  expect(numberOf(ingredient, 'saturates'), lessThanOrEqualTo(fat + 0.5));
  expect(numberOf(ingredient, 'sugars'), lessThanOrEqualTo(carbs + 0.6));
  expect(numberOf(ingredient, 'salt'), inInclusiveRange(0, 100));
  final group = ingredient['food_group'] as String?;
  expect(FoodGroup.fromCode(group), isNotNull, reason: '$id');
  if (!_otherCalories.containsKey(id)) {
    expect(
      (calories - atwater).abs(),
      lessThanOrEqualTo(allowed),
      reason: '$id',
    );
  }
  expect(numberOf(ingredient, 'grams_per_unit'), greaterThan(0));
  if (ingredient['unit'] == 'g') {
    expect(numberOf(ingredient, 'grams_per_unit'), 1, reason: '$id');
  }
}
