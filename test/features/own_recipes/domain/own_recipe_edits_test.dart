import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';
import 'package:mise/features/own_recipes/domain/services/own_recipe_edits.dart';

import '../example_own_recipe.dart';

void main() {
  test('it can be cooked with a name, an ingredient and a step', () {
    expect(ownPorridge.isComplete, isTrue);
    expect(ownPorridge.copyWith(name: ' ').isComplete, isFalse);
    expect(ownPorridge.copyWith(lines: []).isComplete, isFalse);
    expect(ownPorridge.copyWith(steps: []).isComplete, isFalse);
  });

  test('the time moves by 5 minutes, and by 15 above an hour', () {
    int after(int minutes, {required bool isMore}) {
      return OwnRecipeEdits.nextMinutes(minutes, isMore: isMore);
    }

    expect(after(30, isMore: true), 35);
    expect(after(60, isMore: true), 75);
    expect(after(75, isMore: false), 60);
    expect(after(60, isMore: false), 55);
    expect(after(5, isMore: false), 5);
    expect(after(600, isMore: true), 600);
  });

  test('the timer starts at 1 minute and goes back to none', () {
    int? after(int? minutes, {required bool isMore}) {
      return OwnRecipeEdits.nextTimer(minutes, isMore: isMore);
    }

    expect(after(null, isMore: true), 1);
    expect(after(4, isMore: true), 5);
    expect(after(5, isMore: true), 10);
    expect(after(10, isMore: false), 5);
    expect(after(5, isMore: false), 4);
    expect(after(1, isMore: false), isNull);
    expect(after(240, isMore: true), 240);
  });

  test('steps are added, changed, moved and removed', () {
    const third = OwnStep(text: 'Darçın səp.');
    final [first, second] = ownPorridge.steps;
    final three = OwnRecipeEdits.withNewStep(ownPorridge, third);
    expect(three.steps, [first, second, third]);

    expect(OwnRecipeEdits.withMovedStep(three, 0, 2).steps, [
      second,
      third,
      first,
    ]);
    expect(OwnRecipeEdits.withoutStep(three, 1).steps, [first, third]);
    expect(OwnRecipeEdits.withStep(three, 1, third).steps, [
      first,
      third,
      third,
    ]);
  });
}
