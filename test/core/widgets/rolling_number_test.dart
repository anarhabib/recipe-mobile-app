import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/digit_drum.dart';
import 'package:mise/core/widgets/rolling_number.dart';

void main() {
  Future<void> pumpNumber(
    WidgetTester tester,
    int value, {
    bool still = false,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: still),
          child: Center(
            child: RollingNumber(
              value: value,
              format: NumberFormat.decimalPattern('en'),
              style: AppTypography.ringNumber,
              semanticLabel: '$value kcal',
            ),
          ),
        ),
      ),
    );
  }

  /// The characters on screen, from left to right.
  String shown(WidgetTester tester) {
    return [
      for (final text in tester.widgetList<Text>(find.byType(Text))) text.data,
    ].join();
  }

  testWidgets('rolls from zero to the number', (tester) async {
    await pumpNumber(tester, 1505);
    expect(shown(tester), '0,000');

    // Half way, drums show two digits each.
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(Text).evaluate().length, greaterThan(5));

    await tester.pumpAndSettle();
    expect(shown(tester), '1,505');
  });

  testWidgets('keeps its width while it rolls', (tester) async {
    await pumpNumber(tester, 1505);
    final width = tester.getSize(find.byType(RollingNumber)).width;

    for (var frame = 0; frame < 12; frame++) {
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        tester.getSize(find.byType(RollingNumber)).width,
        closeTo(width, 0.01),
      );
    }
  });

  testWidgets('every place keeps its own drum when the number gets longer', (
    tester,
  ) async {
    await pumpNumber(tester, 946);
    await tester.pumpAndSettle();

    // The ones stay at 6, so only the new thousands start from 0.
    await pumpNumber(tester, 1946);
    await tester.pump(const Duration(milliseconds: 10));
    expect(shown(tester), endsWith('946'));

    await tester.pumpAndSettle();
    expect(shown(tester), '1,946');
    expect(find.byType(DigitDrum), findsNWidgets(4));
  });

  testWidgets('shows the number at once when animations are off', (
    tester,
  ) async {
    await pumpNumber(tester, 1505, still: true);

    expect(shown(tester), '1,505');
  });

  testWidgets('is read as one number', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpNumber(tester, 1505, still: true);

    expect(find.semantics.byLabel('1505 kcal'), findsOne);
    expect(find.semantics.byLabel('5'), findsNothing);
    semantics.dispose();
  });
}
