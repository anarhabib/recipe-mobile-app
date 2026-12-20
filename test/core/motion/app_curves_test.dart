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
  test('only the springs go past the end', () {
    const curves = [
      AppCurves.smoothOut,
      AppCurves.morph,
      AppCurves.fly,
      AppCurves.glint,
      AppCurves.easeInOut,
      AppCurves.easeOut,
      AppCurves.linear,
    ];

    for (final curve in curves) {
      expect(peakOf(curve), 1, reason: '$curve');
    }
  });

  test('the springs go only a little too far, and end in place', () {
    expect(peakOf(AppCurves.softSpring), closeTo(1.04, 0.01));
    expect(peakOf(AppCurves.settle), closeTo(1.03, 0.01));
    expect(peakOf(AppCurves.tapSpring), closeTo(1.25, 0.01));

    for (final spring in [
      AppCurves.softSpring,
      AppCurves.settle,
      AppCurves.tapSpring,
    ]) {
      expect(spring.transform(1), 1);
    }
  });
}
