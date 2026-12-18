import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/domain/services/daily_values.dart';

void main() {
  group('DailyValues.share', () {
    test("is the amount's part of the daily value", () {
      expect(DailyValues.share(1000, DailyValues.calories), 0.5);
      expect(DailyValues.share(25, DailyValues.protein), 0.5);
      expect(DailyValues.share(14, DailyValues.fiber), 0.5);
    });

    test('matches the bars in the design for Shah plov', () {
      // Recipe.dc.html: 137 g carbs = 50%, 33 g protein = 66%, 46 g fat = 59%.
      expect(DailyValues.share(137, DailyValues.carbs), closeTo(0.50, 0.01));
      expect(DailyValues.share(33, DailyValues.protein), closeTo(0.66, 0.01));
      expect(DailyValues.share(46, DailyValues.fat), closeTo(0.59, 0.01));
    });

    test('stops at a full day', () {
      expect(DailyValues.share(3000, DailyValues.calories), 1);
    });

    test('is never below zero', () {
      expect(DailyValues.share(-5, DailyValues.fat), 0);
    });
  });
}
