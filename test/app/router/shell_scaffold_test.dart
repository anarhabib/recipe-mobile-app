import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/core/l10n/app_locale.dart';

Future<void> _openApp(WidgetTester tester, {String language = 'az'}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [appLocaleProvider.overrideWithValue(Locale(language))],
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}

// A nav item. Its label is also the screen title, so plain text finders would
// find two widgets.
Finder _navItem(String label) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        widget.properties.button == true &&
        widget.properties.label == label,
  );
}

void main() {
  group('ShellScaffold', () {
    testWidgets('tapping a tab opens its screen', (tester) async {
      await _openApp(tester);

      await tester.tap(_navItem('Gündəlik'));
      await tester.pumpAndSettle();

      // Title and the now open nav item.
      expect(find.text('Gündəlik'), findsNWidgets(2));
      expect(find.text('Kəşf'), findsNothing);

      await tester.tap(_navItem('Kəşf'));
      await tester.pumpAndSettle();

      expect(find.text('Kəşf'), findsNWidgets(2));
    });

    testWidgets('every tab is a labeled button, and only one is open', (
      tester,
    ) async {
      await _openApp(tester);

      expect(
        tester.getSemantics(_navItem('Kəşf')),
        isSemantics(isButton: true, hasTapAction: true, isSelected: true),
      );
      for (final label in ['Gündəlik', 'Səbət', 'Profil']) {
        expect(
          tester.getSemantics(_navItem(label)),
          isSemantics(isButton: true, hasTapAction: true, isSelected: false),
        );
      }
    });

    testWidgets('tabs are big enough to tap', (tester) async {
      await _openApp(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('every tab fits a 390 px phone in $language', (tester) async {
        tester.view
          ..physicalSize = const Size(390, 844)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await _openApp(tester, language: language);

        for (var index = 0; index < 4; index++) {
          final item = find.byWidgetPredicate(
            (widget) => widget is Semantics && widget.properties.button == true,
          );
          await tester.tap(item.at(index));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        }
      });
    }
  });
}
