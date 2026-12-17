import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/motion/app_curves.dart';

/// The highest value a curve reaches on its way from 0 to 1.
double peakOf(Curve curve) {
  var peak = 0.0;

  for (var i = 0; i <= 100; i++) {
    final value = curve.transform(i / 100);
    if (value > peak) peak = value;
  }

  return peak;
}

void main() {
  test('springy curves go past the end and come back', () {
    expect(peakOf(AppCurves.spring), greaterThan(1.05));
    expect(peakOf(AppCurves.softSpring), greaterThan(1.01));
    expect(peakOf(AppCurves.plateDrop), greaterThan(1));
    expect(AppCurves.spring.transform(1), 1);
  });

  test('spring bounces more than softSpring', () {
    expect(peakOf(AppCurves.spring), greaterThan(peakOf(AppCurves.softSpring)));
  });

  test('the other curves never go past the end', () {
    const calmCurves = [
      AppCurves.smoothOut,
      AppCurves.fly,
      AppCurves.dramatic,
      AppCurves.switchBounce,
      AppCurves.easeInOut,
      AppCurves.easeOut,
      AppCurves.linear,
    ];

    for (final curve in calmCurves) {
      expect(peakOf(curve), 1, reason: '$curve');
    }
  });
}
