import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/food_group.dart';
import 'package:nush/features/recipes/domain/entities/health_facts.dart';
import 'package:nush/features/recipes/domain/entities/health_limit.dart';
import 'package:nush/features/recipes/domain/entities/health_problem.dart';
import 'package:nush/features/recipes/domain/entities/health_warning.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/services/healthy_check.dart';

import '../recipe_builders.dart';

/// [grams] of something, with how much of it is fat, sugars and salt.
RecipeIngredient _line(
  FoodGroup group,
  double grams, {
  double saturates = 0,
  double sugars = 0,
  double salt = 0,
  String id = 'test',
}) {
  return RecipeIngredient(
    amount: grams,
    ingredient: testIngredient(
      id: id,
      health: HealthFacts(
        group: group,
        saturates: saturates * 100 / grams,
        sugars: sugars * 100 / grams,
        salt: salt * 100 / grams,
      ),
    ),
  );
}

bool _isHealthy(List<RecipeIngredient> lines, {int servings = 1}) {
  return HealthyCheck.isHealthy(
    testRecipe(ingredients: lines, servings: servings),
  );
}

List<HealthWarning> _warnings(List<RecipeIngredient> lines) {
  return HealthyCheck.warningsOf(testRecipe(ingredients: lines));
}

void main() {
  final good = [_line(.vegetable, 80), _line(.pulse, 43), _line(.other, 60)];

  test('a portion of vegetables and one of beans are healthy', () {
    expect(_isHealthy(good), isTrue);
  });

  test('too much of one thing is healthy with a warning, up to a limit', () {
    for (final (limit, fine, warned, tooMuch) in [
      (HealthLimit.salt, 1.7, 4.9, 5.1),
      (HealthLimit.saturates, 4.0, 11.0, 11.1),
      (HealthLimit.addedSugar, 10.0, 25.0, 25.1),
    ]) {
      RecipeIngredient line(double amount) => switch (limit) {
        .salt => _line(.other, 50, salt: amount),
        .saturates => _line(.other, 50, saturates: amount),
        .addedSugar => _line(.addedSugar, 50, sugars: amount),
      };

      expect(_isHealthy([...good, line(fine)]), isTrue);
      expect(_warnings([...good, line(fine)]), isEmpty);
      expect(_isHealthy([...good, line(warned)]), isTrue);
      expect(_warnings([...good, line(warned)]).single.limit, limit);
      expect(_isHealthy([...good, line(tooMuch)]), isFalse);
      expect(_warnings([...good, line(tooMuch)]).single.limit, limit);
    }
  });

  test('a warning names what the cook can use less of', () {
    final warning = _warnings([
      _line(.seafood, 100, salt: 1.6),
      _line(.other, 16, salt: 1.5, id: 'soy'),
      _line(.cheese, 10, salt: 0.1),
    ]).single;

    expect(warning.useLess?.id, 'soy');
    expect(warning.grams, closeTo(3.2, 0.001));
  });

  test('no advice for the main food or when it changes little', () {
    final eggs = _line(.egg, 100, saturates: 4);

    expect(
      _warnings([eggs, _line(.other, 5, saturates: 1)]).single.useLess,
      isNull,
    );
    expect(_warnings([_line(.other, 200, salt: 3)]).single.useLess, isNull);
  });

  test('the fat of fish and the sugar of fruit are not counted', () {
    final salmon = _line(.seafood, 150, saturates: 5);
    final apple = _line(.fruit, 150, sugars: 16);

    expect(_isHealthy([...good, salmon, apple]), isTrue);
  });

  test('processed meat is never healthy', () {
    expect(_isHealthy([...good, _line(.processedMeat, 5)]), isFalse);
  });

  test('staying under the limits is not enough', () {
    final rice = _line(.other, 200);

    expect(_isHealthy([rice]), isFalse);
    expect(_isHealthy([_line(.leanMeat, 200), rice]), isFalse);
    // Vegetables only, next to a lot of rice.
    expect(_isHealthy([_line(.vegetable, 200), rice]), isFalse);
    expect(_isHealthy([_line(.vegetable, 71), _line(.egg, 100)]), isFalse);
  });

  test('a plain salad needs no second kind of food', () {
    expect(_isHealthy([_line(.vegetable, 200), _line(.other, 10)]), isTrue);
  });

  test('it looks at one serving, not the whole pot', () {
    final pot = [
      _line(.vegetable, 160),
      _line(.pulse, 86),
      _line(.other, 10, salt: 6),
    ];

    expect(_isHealthy(pot), isFalse);
    expect(_isHealthy(pot, servings: 2), isTrue);
  });

  test('unknown facts are never healthy', () {
    final unknown = RecipeIngredient(ingredient: testIngredient(), amount: 1);

    expect(_isHealthy([...good, unknown]), isFalse);
    expect(_isHealthy([]), isFalse);
  });

  test('the main reason why a dish is not healthy', () {
    HealthProblem? problemOf(List<RecipeIngredient> lines) {
      return HealthyCheck.problemOf(testRecipe(ingredients: lines));
    }

    expect(problemOf(good), isNull);
    expect(problemOf([_line(.other, 100)]), HealthProblem.fewVegetables);
    expect(
      problemOf([...good, _line(.other, 50, salt: 6)]),
      HealthProblem.salt,
    );
    expect(
      problemOf([...good, _line(.other, 50, saturates: 12)]),
      HealthProblem.saturates,
    );
    expect(
      problemOf([...good, _line(.addedSugar, 50, sugars: 26)]),
      HealthProblem.addedSugar,
    );
    expect(
      problemOf([_line(.processedMeat, 50, salt: 6)]),
      HealthProblem.processedMeat,
    );
    // Nothing is certain without the facts.
    expect(
      problemOf([RecipeIngredient(amount: 1, ingredient: testIngredient())]),
      isNull,
    );
  });

  test('an own meal only has too much of something', () {
    final fatty = [_line(.other, 100, saturates: 20)];

    expect(HealthyCheck.excessOf([_line(.egg, 50)], servings: 1), isNull);
    expect(HealthyCheck.excessOf(fatty, servings: 1), HealthProblem.saturates);
    expect(HealthyCheck.excessOf(fatty, servings: 2), isNull);
  });
}
