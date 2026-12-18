import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/blur_swap.dart';

void main() {
  Future<void> pumpNumber(
    WidgetTester tester,
    int number, {
    bool disableAnimations = false,
  }) {
    return tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: BlurSwap(
            slideFrom: const Offset(0, 8),
            child: Text('$number', key: ValueKey(number)),
          ),
        ),
      ),
    );
  }

  double opacityOf(WidgetTester tester, String text) {
    final opacity = tester.widget<Opacity>(
      find.ancestor(of: find.text(text), matching: find.byType(Opacity)),
    );

    return opacity.opacity;
  }

  testWidgets('shows its child', (tester) async {
    await pumpNumber(tester, 4);

    expect(find.text('4'), findsOneWidget);
    expect(opacityOf(tester, '4'), 1);
  });

  testWidgets('the new child blurs in and the old one is gone at once', (
    tester,
  ) async {
    await pumpNumber(tester, 4);
    await pumpNumber(tester, 5);
    await tester.pump(AppDurations.numberSwap ~/ 4);

    expect(opacityOf(tester, '4'), 0);
    expect(opacityOf(tester, '5'), inExclusiveRange(0, 1));
    expect(find.byType(ImageFiltered), findsOneWidget);

    await tester.pump(AppDurations.numberSwap);

    expect(find.text('4'), findsNothing);
    expect(opacityOf(tester, '5'), 1);
    expect(find.byType(ImageFiltered), findsNothing);
  });

  testWidgets('swaps at once when animations are off', (tester) async {
    await pumpNumber(tester, 4, disableAnimations: true);
    await pumpNumber(tester, 5, disableAnimations: true);
    await tester.pump();

    expect(find.text('4'), findsNothing);
    expect(opacityOf(tester, '5'), 1);
  });
}
