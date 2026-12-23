import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/widgets/rise_in.dart';

Future<void> _pump(WidgetTester tester, {required bool still, int order = 0}) {
  return tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: child ?? const SizedBox.shrink(),
      ),
      home: RiseIn(order: order, child: const Text('Hello')),
    ),
  );
}

double _opacity(WidgetTester tester) {
  return tester
      .widget<Opacity>(
        find.ancestor(of: find.text('Hello'), matching: find.byType(Opacity)),
      )
      .opacity;
}

void main() {
  testWidgets('fades in and ends fully shown', (tester) async {
    await _pump(tester, still: false);
    expect(_opacity(tester), 0);

    await tester.pumpAndSettle();
    expect(_opacity(tester), 1);
  });

  testWidgets('a later block waits for the ones before it', (tester) async {
    await _pump(tester, still: false, order: 3);
    await tester.pump(AppDurations.riseStagger * 2);

    expect(_opacity(tester), 0);
  });

  testWidgets('with animations off it is shown at once', (tester) async {
    await _pump(tester, still: true);
    await tester.pump();

    expect(_opacity(tester), 1);
  });
}
