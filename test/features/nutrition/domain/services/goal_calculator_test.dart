import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/nutrition/domain/entities/activity_level.dart';
import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:mise/features/nutrition/domain/entities/body_sex.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/domain/entities/weight_aim.dart';
import 'package:mise/features/nutrition/domain/services/goal_calculator.dart';

const _woman = BodyProfile(
  sex: .female,
  age: 30,
  heightCm: 165,
  weightKg: 60,
  activity: .regularSport,
  aim: .keep,
);

const _man = BodyProfile(
  sex: .male,
  age: 30,
  heightCm: 180,
  weightKg: 80,
  activity: .dailySport,
  aim: .keep,
);

void main() {
  // Worked out by hand from the published formula:
  // 10 × kg + 6.25 × cm − 5 × years, + 5 for men, − 161 for women.
  test('resting calories follow Mifflin-St Jeor', () {
    expect(GoalCalculator.restingCalories(_woman), 1320.25);
    expect(GoalCalculator.restingCalories(_man), 1780);
  });

  test('activity multiplies the resting calories', () {
    expect(
      GoalCalculator.maintenanceCalories(_woman),
      closeTo(1320.25 * 1.6, 0.001),
    );
    expect(GoalCalculator.maintenanceCalories(_man), 1780 * 1.75);
  });

  test('keeping the weight', () {
    final goals = GoalCalculator.goalsFor(_woman);

    // 2 112 kcal, 48 g of protein is under 10%, so 10% of 2 100 kcal.
    expect(Nutrient.values.map(goals.of), [2100, 55, 315, 70, 29]);
  });

  test('losing takes 500 kcal off, gaining adds 300', () {
    final less = GoalCalculator.goalsFor(_man.copyWith(aim: .lose));
    final more = GoalCalculator.goalsFor(_man.copyWith(aim: .gain));

    // 3 115 kcal keep the weight.
    expect(less.of(.calories), 2600);
    expect(more.of(.calories), 3400);
    // 1.6 g per kg.
    expect(less.of(.protein), 130);
    expect(more.of(.protein), 130);
  });

  test('a deficit stops at 1 200 kcal for women and 1 500 for men', () {
    final woman = _woman.copyWith(activity: .noSport, aim: .lose);
    final man = _man.copyWith(
      age: 70,
      heightCm: 170,
      weightKg: 70,
      activity: .noSport,
      aim: .lose,
    );

    // 1 848 − 500 is above her limit; a smaller woman meets it.
    expect(GoalCalculator.goalsFor(woman).of(.calories), 1350);
    expect(
      GoalCalculator.goalsFor(woman.copyWith(age: 60, weightKg: 55))
          .of(.calories),
      1200,
    );
    expect(GoalCalculator.goalsFor(man).of(.calories), 1500);
  });

  test('a deficit is never more than what keeps the weight', () {
    final small = _man.copyWith(
      age: 80,
      heightCm: 150,
      weightKg: 45,
      activity: .noSport,
      aim: .lose,
    );

    expect(GoalCalculator.goalsFor(small).of(.calories), lessThan(1500));
  });

  test('someone underweight keeps their weight instead of losing', () {
    final thin = _woman.copyWith(weightKg: 48, aim: .lose);

    expect(GoalCalculator.aimFor(thin), WeightAim.keep);
    expect(
      GoalCalculator.goalsFor(thin),
      GoalCalculator.goalsFor(thin.copyWith(aim: .keep)),
    );
    expect(GoalCalculator.aimFor(thin.copyWith(aim: .gain)), WeightAim.gain);
  });

  test('protein does not count extra weight', () {
    final heavy = _man.copyWith(weightKg: 140, aim: .lose);

    // 1.6 g for each of the 81 kg that give a body mass index of 25.
    expect(GoalCalculator.goalsFor(heavy).of(.protein), 130);
  });

  test('every possible adult gets healthy shares that add up', () {
    for (final body in _adults()) {
      final goals = GoalCalculator.goalsFor(body);
      final calories = goals.of(.calories);
      final protein = goals.of(.protein) * 4 / calories;
      final carbs = goals.of(.carbs) * 4 / calories;
      final fat = goals.of(.fat) * 9 / calories;

      // The recommended ranges, with room for rounding to 5 g.
      expect(protein, inInclusiveRange(0.09, 0.36), reason: '$body');
      expect(carbs, inInclusiveRange(0.43, 0.66), reason: '$body');
      expect(fat, inInclusiveRange(0.20, 0.35), reason: '$body');
      expect(protein + carbs + fat, closeTo(1, 0.02), reason: '$body');
    }
  });
}

Iterable<BodyProfile> _adults() sync* {
  for (final sex in BodySex.values) {
    for (final activity in ActivityLevel.values) {
      for (final aim in WeightAim.values) {
        for (final (age, height, weight) in const [
          (18, 120.0, 35.0),
          (80, 120.0, 35.0),
          (30, 170.0, 70.0),
          (18, 230.0, 250.0),
          (80, 230.0, 250.0),
          (45, 160.0, 120.0),
        ]) {
          yield BodyProfile(
            sex: sex,
            age: age,
            heightCm: height,
            weightKg: weight,
            activity: activity,
            aim: aim,
          );
        }
      }
    }
  }
}
