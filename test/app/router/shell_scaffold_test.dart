import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_pill.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../open_app.dart';

Future<void> _openApp(WidgetTester tester, {String language = 'az'}) {
  return openApp(tester, language: language, route: AppRoute.discover);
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

      expect(find.byType(DiscoverScreen), findsOneWidget);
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

    testWidgets('the olive pill slides under the tapped tab', (tester) async {
      await tester.pumpWidget(testApp());
      goTo(tester, AppRoute.discover);
      // flutter_animate keeps Welcome's entrance delays running after the
      // screen closes. Let them run out, or the test ends with timers left.
      // Discover's plate spins forever, so pumpAndSettle can't be used.
      for (var step = 0; step < 10; step++) {
        await tester.pump(const Duration(milliseconds: 300));
      }

      final pill = find.descendant(
        of: find.byType(NavPill),
        matching: find.byType(AnimatedPositioned),
      );
      double pillLeft() {
        return tester.getRect(pill).left -
            tester.getRect(find.byType(NavPill)).left;
      }

      final start = pillLeft();
      await tester.tap(_navItem('Gündəlik'));
      await tester.pump();
      await tester.pump(AppDurations.navSlide ~/ 4);
      final middle = pillLeft();
      await tester.pump(AppDurations.navSlide);
      final end = pillLeft();

      expect(end, greaterThan(start));
      expect(middle, greaterThan(start));
      expect(middle, lessThan(end));

      // The loops never end, so the test removes the app itself.
      await tester.pumpWidget(const SizedBox());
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
          final item = find.descendant(
            of: find.byType(NavPill),
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is Semantics && widget.properties.button == true,
            ),
          );
          await tester.tap(item.at(index));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        }
      });
    }
  });
}
