import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/widgets/blur_swap.dart';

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

  bool isBlurred(WidgetTester tester, String text) {
    final filter = tester.widget<ImageFiltered>(
      find.ancestor(of: find.text(text), matching: find.byType(ImageFiltered)),
    );

    return filter.enabled;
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
    expect(isBlurred(tester, '5'), isTrue);

    await tester.pump(AppDurations.numberSwap);

    expect(find.text('4'), findsNothing);
    expect(opacityOf(tester, '5'), 1);
    expect(isBlurred(tester, '5'), isFalse);
  });

  testWidgets('keeps the new child through the whole swap', (tester) async {
    var starts = 0;
    Widget swap(int number) => Directionality(
      textDirection: TextDirection.ltr,
      child: BlurSwap(
        child: _StartCounter(key: ValueKey(number), onStart: () => starts++),
      ),
    );

    await tester.pumpWidget(swap(4));
    await tester.pumpAndSettle();
    starts = 0;
    await tester.pumpWidget(swap(5));
    await tester.pumpAndSettle();

    // Started again, its own animations would play twice.
    expect(starts, 1);
  });

  testWidgets('swaps at once when animations are off', (tester) async {
    await pumpNumber(tester, 4, disableAnimations: true);
    await pumpNumber(tester, 5, disableAnimations: true);
    await tester.pump();

    expect(find.text('4'), findsNothing);
    expect(opacityOf(tester, '5'), 1);
  });
}

class _StartCounter extends StatefulWidget {
  const new({required this.onStart, super.key});

  final VoidCallback onStart;

  @override
  State<_StartCounter> createState() => _StartCounterState();
}

class _StartCounterState extends State<_StartCounter> {
  @override
  void initState() {
    super.initState();
    widget.onStart();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
