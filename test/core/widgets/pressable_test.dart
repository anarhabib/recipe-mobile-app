import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/widgets/pressable.dart';

void main() {
  Future<void> pumpPressable(
    WidgetTester tester, {
    required VoidCallback onTap,
  }) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: .ltr,
        child: Center(
          child: Pressable(
            onTap: onTap,
            semanticLabel: 'Close',
            child: const SizedBox.square(dimension: 50),
          ),
        ),
      ),
    );
  }

  double currentScale(WidgetTester tester) {
    return tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;
  }

  testWidgets('calls onTap when tapped', (tester) async {
    var taps = 0;
    await pumpPressable(tester, onTap: () => taps++);

    await tester.tap(find.byType(Pressable));

    expect(taps, 1);
  });

  testWidgets('shrinks while pressed and grows back on release', (
    tester,
  ) async {
    await pumpPressable(tester, onTap: () {});

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Pressable)),
    );
    await tester.pump();

    expect(currentScale(tester), 0.97);

    await gesture.up();
    await tester.pumpAndSettle();

    expect(currentScale(tester), 1);
  });

  testWidgets('is a labeled button for screen readers', (tester) async {
    await pumpPressable(tester, onTap: () {});

    expect(
      tester.getSemantics(find.byType(Pressable)),
      isSemantics(isButton: true, hasTapAction: true, label: 'Close'),
    );
  });

  testWidgets('a press is reported, but the start of a scroll is not', (
    tester,
  ) async {
    final presses = <bool>[];
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: ListView(
          children: [
            Pressable(
              onTap: () {},
              onPressedChanged: presses.add,
              child: const SizedBox(height: 2000),
            ),
          ],
        ),
      ),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(presses, isEmpty);

    await tester.tap(find.byType(ListView));
    await tester.pumpAndSettle();
    expect(presses, [true, false]);
  });
}
