import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/widgets/progress_ring.dart';

void main() {
  Future<void> pumpRing(
    WidgetTester tester, {
    required double value,
    bool disableAnimations = false,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Center(
          child: ProgressRing(
            value: value,
            size: 44,
            strokeWidth: 6,
            color: AppColors.tomato,
            trackColor: AppColors.track,
            duration: const Duration(seconds: 1),
            delay: const Duration(milliseconds: 500),
          ),
        ),
      ),
    );
  }

  TweenAnimationBuilder<double> fill(WidgetTester tester) {
    return tester.widget<TweenAnimationBuilder<double>>(
      find.byType(TweenAnimationBuilder<double>),
    );
  }

  testWidgets('has the size it was given', (tester) async {
    await pumpRing(tester, value: 0.5, disableAnimations: true);

    expect(tester.getSize(find.byType(CustomPaint).last), const Size(44, 44));
  });

  testWidgets('waits for the delay, then fills to the value', (tester) async {
    await pumpRing(tester, value: 0.6);

    final ring = fill(tester);
    final curve = ring.curve as Interval;

    // 500 ms of waiting in a 1.5 s animation: the first third.
    expect(ring.duration, const Duration(milliseconds: 1500));
    expect(curve.begin, closeTo(1 / 3, 0.001));
    expect(ring.tween.end, 0.6);
  });

  testWidgets('shows the value at once when animations are off', (
    tester,
  ) async {
    await pumpRing(tester, value: 0.6, disableAnimations: true);

    expect(fill(tester).duration, Duration.zero);
  });

  testWidgets('is hidden from screen readers', (tester) async {
    await pumpRing(tester, value: 0.6, disableAnimations: true);

    expect(find.byType(ExcludeSemantics), findsWidgets);
  });
}
