import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';

import '../../../../app/open_app.dart';
import '../../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

/// A snack: picked from the Add sheet, logged by amount and changed later.
void main() {
  // A Friday, at lunch: a snack is a snack at any hour.
  final friday = DateTime(2026, 12, 18, 13);

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('walnuts are logged by the handful and changed', (tester) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.diary, clock: () => friday);
    await tapText(tester, 'Əlavə et');
    await tapText(tester, 'Qəlyanaltı');

    await tapText(tester, 'Qoz ləpəsi');
    expect(find.text('30'), findsOneWidget);
    await tapText(tester, 'Hazırdır');

    expect(find.text('Qəlyanaltı · 30 q'), findsOneWidget);

    await tester.ensureVisible(find.text('Qəlyanaltı · 30 q'));
    await tapText(tester, 'Qoz ləpəsi');
    await tester.tap(find.bySemanticsLabel('Artır'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Hazırdır');

    expect(find.text('Qəlyanaltı · 40 q'), findsOneWidget);
  });
}
