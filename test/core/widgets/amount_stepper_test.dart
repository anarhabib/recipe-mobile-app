import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/amount_stepper.dart';

Future<List<String>> _pump(
  WidgetTester tester, {
  bool canLower = true,
  bool canRaise = true,
}) async {
  final taps = <String>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Center(
        child: AmountStepper(
          amount: '2',
          unit: 'porsiya',
          rose: true,
          lessLabel: 'Az',
          moreLabel: 'Çox',
          onLess: canLower ? () => taps.add('less') : null,
          onMore: canRaise ? () => taps.add('more') : null,
        ),
      ),
    ),
  );

  return taps;
}

void main() {
  testWidgets('the buttons tell which way to change', (tester) async {
    final taps = await _pump(tester);

    await tester.tap(find.bySemanticsLabel('Az'));
    await tester.tap(find.bySemanticsLabel('Çox'));

    expect(taps, ['less', 'more']);
  });

  testWidgets('a button at the limit does nothing', (tester) async {
    final taps = await _pump(tester, canRaise: false);

    await tester.tap(find.bySemanticsLabel('Çox'), warnIfMissed: false);

    expect(taps, isEmpty);
  });

  testWidgets('screen readers hear the amount with its unit', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    expect(find.semantics.byLabel(RegExp('2\nporsiya')), findsOne);
    semantics.dispose();
  });
}
