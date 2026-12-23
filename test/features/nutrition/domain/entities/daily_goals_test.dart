import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/daily_goals.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';

void main() {
  const standard = DailyGoals();

  test('the standard goals are the reference values', () {
    expect(Nutrient.values.map(standard.of), [2000, 50, 275, 78, 28]);
    expect(standard.isStandard, isTrue);
  });

  test('the other goals follow the calories', () {
    const goals = DailyGoals(picked: {.calories: 3000});

    expect(goals.of(.protein), 75);
    expect(goals.of(.fiber), 42);
  });

  test('a picked goal stays when the calories change', () {
    const goals = DailyGoals(picked: {.protein: 120});

    expect(goals.raised(.calories).of(.protein), 120);
  });

  test('goals that follow the calories stay inside their limits', () {
    for (final calories in [Nutrient.calories.min, Nutrient.calories.max]) {
      final goals = DailyGoals(picked: {.calories: calories});

      for (final nutrient in Nutrient.values) {
        expect(
          nutrient.allows(goals.of(nutrient)),
          isTrue,
          reason: '$nutrient',
        );
      }
    }
  });

  test('a step goes to the next round number', () {
    expect(standard.raised(.fat).of(.fat), 80);
    expect(standard.lowered(.fat).of(.fat), 75);
    expect(standard.raised(.calories).of(.calories), 2050);
    expect(standard.lowered(.calories).of(.calories), 1950);
  });

  test('a goal stops at its limits', () {
    const lowest = DailyGoals(picked: {.calories: 1200});
    const highest = DailyGoals(picked: {.calories: 5000});

    expect(lowest.canLower(.calories), isFalse);
    expect(lowest.lowered(.calories), lowest);
    expect(highest.canRaise(.calories), isFalse);
    expect(highest.raised(.calories), highest);
  });

  group('share', () {
    test("is the amount's part of the goal", () {
      const goals = DailyGoals(picked: {.protein: 100});

      expect(goals.share(.protein, 25), 0.25);
      expect(standard.share(.calories, 1000), 0.5);
    });

    test('matches the bars in the design for Shah plov', () {
      // Recipe.dc.html: 137 g carbs = 50%, 33 g protein = 66%, 46 g fat = 59%.
      expect(standard.share(.carbs, 137), closeTo(0.50, 0.01));
      expect(standard.share(.protein, 33), closeTo(0.66, 0.01));
      expect(standard.share(.fat, 46), closeTo(0.59, 0.01));
    });

    test('is never above a full day or below zero', () {
      expect(standard.share(.calories, 3000), 1);
      expect(standard.share(.fat, -5), 0);
    });
  });
}
