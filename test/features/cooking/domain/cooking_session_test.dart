import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/cooking/domain/cooking_session.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

import '../../recipes/domain/recipe_builders.dart';

RecipeStep _step(int number, {Duration? timer, List<String> ids = const []}) {
  return RecipeStep(
    stepNumber: number,
    tag: testText('tag'),
    title: testText('step $number'),
    text: testText('text'),
    timer: timer,
    ingredientIds: ids,
  );
}

void main() {
  const minute = Duration(minutes: 1);
  final start = DateTime(2026, 12, 20, 18);
  final oneSecondLater = start.add(const Duration(seconds: 1));
  final recipe =
      testRecipe(
        ingredients: [
          for (final id in ['rice', 'lamb', 'ghee'])
            RecipeIngredient(ingredient: testIngredient(id: id), amount: 1),
        ],
      ).copyWith(
        steps: [
          _step(1, timer: minute, ids: ['ghee', 'rice']),
          _step(2),
          _step(3, timer: minute),
        ],
      );

  group('CookingSession', () {
    test('starts at the first step with its timer ready', () {
      final session = CookingSession.start(recipe);

      expect(session.isFirst, isTrue);
      expect(session.isLast, isFalse);
      expect(session.stepCount, 3);
      expect(session.timer?.total, minute);
    });

    test('moves between steps and stops at both ends', () {
      final first = CookingSession.start(recipe);
      expect(first.previous(), first);

      final second = first.next();
      expect(second.step.stepNumber, 2);
      expect(second.movedForward, isTrue);
      expect(second.timer, isNull);

      final last = second.next();
      expect(last.isLast, isTrue);
      expect(last.next(), last);
      expect(last.previous().movedForward, isFalse);
    });

    test('goes to any step, and stays when there is no such step', () {
      final first = CookingSession.start(recipe);
      final last = first.goTo(2);

      expect(last.stepIndex, 2);
      expect(last.movedForward, isTrue);
      expect(last.goTo(0).movedForward, isFalse);
      expect(last.goTo(3), last);
      expect(last.goTo(-1), last);
    });

    test('a step opens with a full timer, also when the cook comes back', () {
      final first = CookingSession.start(recipe);
      final half = first.copyWith(
        timer: first.timer?.start(start).tick(oneSecondLater),
      );

      expect(half.next().previous().timer, first.timer);
    });

    test('progress is full before the step, and follows its timer', () {
      final last = CookingSession.start(recipe).next().next();
      final ticking = last.copyWith(
        timer: last.timer?.start(start).tick(oneSecondLater),
      );

      expect(ticking.progressOf(0), 1);
      expect(ticking.progressOf(2), closeTo(1 / 60, 0.001));
      expect(CookingSession.start(recipe).progressOf(1), 0);
      // A step without a timer has nothing to follow.
      expect(CookingSession.start(recipe).next().progressOf(1), 0);
    });

    test("lists the step's ingredients in the step's order", () {
      final names = CookingSession.start(recipe).stepIngredients
          .map((ingredient) => ingredient.id);

      expect(names, ['ghee', 'rice']);
    });
  });
}
