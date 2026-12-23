import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/data/dtos/recipe_step_dto.dart';

import '../seed_fixture.dart';

void main() {
  test('timer_seconds becomes a Duration', () {
    final step = RecipeStepDto.fromJson(stepJson()).toEntity();

    expect(step.stepNumber, 1);
    expect(step.tag.resolve('en'), 'Prep');
    expect(step.timer, const Duration(seconds: 90));
    expect(step.ingredientIds, ['thin-lavash']);
  });

  test('a null timer and missing ingredient_ids are allowed', () {
    final json = {...stepJson(), 'timer_seconds': null}
      ..remove('ingredient_ids');
    final step = RecipeStepDto.fromJson(json).toEntity();

    expect(step.timer, isNull);
    expect(step.ingredientIds, isEmpty);
  });
}
