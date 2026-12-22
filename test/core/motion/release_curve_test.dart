import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/motion/release_curve.dart';

void main() {
  group('ReleaseCurve', () {
    test('never goes too far and never turns back', () {
      for (final speed in const [-20.0, 0.0, 3.0, 8.0, 50.0]) {
        final curve = ReleaseCurve(speed: speed);
        var last = 0.0;

        for (var step = 1; step <= 100; step++) {
          final now = curve.transform(step / 100);
          expect(now, inInclusiveRange(last, 1), reason: 'speed $speed');
          last = now;
        }
      }
    });

    test('a faster finger is ahead', () {
      const slow = ReleaseCurve(speed: 0);
      const fast = ReleaseCurve(speed: 6);

      expect(fast.transform(0.2), greaterThan(slow.transform(0.2) + 0.1));
    });

    test('ends without a jump', () {
      expect(const ReleaseCurve(speed: 0).transform(0.999), greaterThan(0.99));
    });
  });
}
