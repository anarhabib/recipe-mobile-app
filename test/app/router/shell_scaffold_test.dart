import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_active_circle.dart';
import 'package:mise/app/router/nav_bar.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_search.dart';
import 'package:mise/app/router/nav_tab.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../open_app.dart';

Future<void> _openApp(WidgetTester tester, {String language = 'az'}) {
  return openApp(tester, language: language, route: AppRoute.discover);
}

// A tab bar button, found by its screen reader name. Tabs show no text.
Finder _button(String label) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        widget.properties.button == true &&
        widget.properties.label == label,
  );
}

Future<void> _openSearch(WidgetTester tester) async {
  await tester.tap(_button('Resept axtar'));
  await tester.pumpAndSettle();
}

void main() {
  group('ShellScaffold', () {
    testWidgets('tapping a tab opens its screen', (tester) async {
      await _openApp(tester);

      await tester.tap(_button('Gündəlik'));
      await tester.pumpAndSettle();

      expect(find.byType(DiaryScreen), findsOneWidget);
      expect(find.byType(DiscoverScreen), findsNothing);

      await tester.tap(_button('Kəşf'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('every tab is a labeled button, and only one is open', (
      tester,
    ) async {
      await _openApp(tester);

      expect(
        tester.getSemantics(_button('Kəşf')),
        isSemantics(isButton: true, hasTapAction: true, isSelected: true),
      );
      for (final label in ['Gündəlik', 'Səbət', 'Profil']) {
        expect(
          tester.getSemantics(_button(label)),
          isSemantics(isButton: true, hasTapAction: true, isSelected: false),
        );
      }
    });

    testWidgets('the white circle slides under the tapped tab', (tester) async {
      await tester.pumpWidget(testApp());
      goTo(tester, AppRoute.discover);
      // flutter_animate keeps Welcome's entrance delays running after the
      // screen closes. Let them run out, or the test ends with timers left.
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      double capsuleLeft() {
        return tester.getRect(find.byType(NavActiveCircle)).left -
            tester.getRect(find.byType(NavBar)).left;
      }

      final start = capsuleLeft();
      await tester.tap(_button('Gündəlik'));
      await tester.pump();
      await tester.pump(AppDurations.navSlide ~/ 4);
      final middle = capsuleLeft();
      await tester.pumpAndSettle();
      final end = capsuleLeft();

      expect(middle, greaterThan(start));
      // Diary is the second tab: one circle and one gap further right.
      expect(end - start, moreOrLessEquals(NavLayout.slot));
    });

    testWidgets(
      'Search turns into a field, and the bar folds around the open tab',
      (tester) async {
        await _openApp(tester);
        await _openSearch(tester);

        expect(tester.getSize(find.byType(NavBar)).width, NavLayout.height);
        expect(
          tester.getSize(find.byType(NavSearch)).width,
          NavLayout.searchOpen,
        );
        expect(find.text('Plov, mərci, reyhan…'), findsOneWidget);
        expect(tester.testTextInput.isVisible, isTrue);

        // Hidden tabs are skipped by screen readers.
        expect(find.semantics.byLabel('Gündəlik'), findsNothing);

        await tester.tap(_button('Kəşf bölməsinə qayıt'));
        await tester.pumpAndSettle();

        // 4 circles, 3 gaps and the inset on both sides: 266.
        expect(
          tester.getSize(find.byType(NavBar)).width,
          NavLayout.circle * 4 +
              NavLayout.circleGap * 3 +
              NavLayout.barInset * 2,
        );
        expect(find.semantics.byLabel('Gündəlik'), findsOneWidget);
      },
    );

    testWidgets('the close button closes search and forgets the text', (
      tester,
    ) async {
      await _openApp(tester);
      await _openSearch(tester);
      await tester.enterText(find.byType(TextField), 'plov');

      await tester.tap(_button('Axtarışı bağla'));
      await tester.pumpAndSettle();

      expect(tester.getSize(find.byType(NavSearch)).width, NavLayout.height);
      expect(find.text('plov'), findsNothing);
    });

    testWidgets('the open field stays above the keyboard', (tester) async {
      tester.view
        ..physicalSize = const Size(390, 844)
        ..devicePixelRatio = 1
        ..viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.reset);
      await _openApp(tester);
      await _openSearch(tester);

      expect(
        tester.getRect(find.byType(NavSearch)).bottom,
        lessThanOrEqualTo(844 - 300),
      );
    });

    testWidgets('buttons are big enough to tap, with search open or closed', (
      tester,
    ) async {
      await _openApp(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      await _openSearch(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });

    for (final width in [360.0, 390.0]) {
      for (final language in ['az', 'ru', 'en']) {
        testWidgets('the bar fits a $width px phone in $language', (
          tester,
        ) async {
          tester.view
            ..physicalSize = Size(width, 800)
            ..devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          await _openApp(tester, language: language);

          for (var index = 0; index < 4; index++) {
            await tester.tap(find.byType(NavTab).at(index));
            await tester.pumpAndSettle();
          }
          await tester.tap(find.byType(NavSearch));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
