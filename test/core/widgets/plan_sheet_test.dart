import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/plan_sheet.dart';

final _friday = DateTime(2026, 12, 18);
final List<DateTime> _days = [
  for (var index = 0; index < 4; index++)
    DateTime(_friday.year, _friday.month, _friday.day + index),
];
const _slots = ['Səhər yeməyi', 'Nahar', 'Şam yeməyi', 'Qəlyanaltı'];

/// Opens the sheet from a button and keeps what it gives back.
Future<List<PlanChoice?>> _open(WidgetTester tester) async {
  final answers = <PlanChoice?>[];
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('az'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async => answers.add(
            await showPlanSheet(
              context,
              dish: 'Göy kükü',
              days: _days,
              firstDay: _days[1],
              slotNames: _slots,
              firstSlot: 0,
              languageCode: 'az',
            ),
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();

  return answers;
}

void main() {
  testWidgets('shows today as a word and the dish', (tester) async {
    await _open(tester);

    expect(find.text('Bu gün'), findsOneWidget);
    expect(find.text('Göy kükü'), findsOneWidget);
  });

  testWidgets('gives the picked day and meal of the day', (tester) async {
    final answers = await _open(tester);

    await tester.tap(find.text('Nahar'));
    await tester.pump();
    await tester.tap(find.text('Plana əlavə et').last);
    await tester.pumpAndSettle();

    expect(answers, [(day: _days[1], slotIndex: 1)]);
  });

  testWidgets('a picked day can be changed', (tester) async {
    final answers = await _open(tester);

    await tester.tap(find.text('21'));
    await tester.pump();
    await tester.tap(find.text('Plana əlavə et').last);
    await tester.pumpAndSettle();

    expect(answers, [(day: _days[3], slotIndex: 0)]);
  });
}
