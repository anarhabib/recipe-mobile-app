import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/count_badge.dart';

Future<void> _pump(WidgetTester tester, int count) {
  return tester.pumpWidget(
    MaterialApp(
      home: Center(child: CountBadge(count: count)),
    ),
  );
}

void main() {
  testWidgets('zero shows nothing', (tester) async {
    await _pump(tester, 0);

    expect(find.byType(Text), findsNothing);
  });

  testWidgets('the new number waits for the dot to land', (tester) async {
    await _pump(tester, 2);
    expect(find.text('2'), findsOneWidget);

    await _pump(tester, 11);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('2'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('11'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('a lower number shows at once', (tester) async {
    await _pump(tester, 2);
    await _pump(tester, 1);

    expect(find.text('1'), findsOneWidget);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
