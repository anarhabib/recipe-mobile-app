import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/nutrition/presentation/screens/body_screen.dart';
import 'package:mise/features/onboarding/presentation/providers/welcome_recipes.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/onboarding/presentation/welcome_pages.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../../../../app/open_app.dart';
import '../../../../app/seeded_recipe_repository.dart';

void _setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

// A tappable language in the switch, found by its screen reader name.
Finder _language(String nativeName) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        widget.properties.button == true &&
        widget.properties.label == nativeName,
  );
}

Future<Recipe> _seedRecipe(String id) async {
  final result = await seededRecipeRepository().recipeById(id);

  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}

void main() {
  group('WelcomeScreen', () {
    for (final language in ['az', 'ru', 'en']) {
      for (final size in const [Size(390, 844), Size(360, 640)]) {
        testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
            'phone in $language', (tester) async {
          _setScreen(tester, size);

          await openApp(tester, language: language);

          expect(tester.takeException(), isNull);
          expect(find.byType(WelcomeScreen), findsOneWidget);
        });
      }
    }

    testWidgets('each page presents its features', (tester) async {
      _setScreen(tester, const Size(390, 844));
      await openApp(tester);
      final pages = welcomePages(
        AppLocalizations.of(tester.element(find.byType(WelcomeScreen))),
      );

      for (final (index, page) in pages.indexed) {
        expect(
          find.textContaining(page.bold, findRichText: true),
          findsOneWidget,
        );
        for (final (_, text) in page.features) {
          expect(find.text(text), findsOneWidget);
        }
        if (index < pages.length - 1) {
          await tester.tap(find.text('Növbəti'));
          await tester.pumpAndSettle();
        }
      }
    });

    testWidgets('screen readers name only the dish of the open page', (
      tester,
    ) async {
      final bowl = await _seedRecipe(welcomeRecipeIds.first);
      final menemen = await _seedRecipe(welcomeRecipeIds.last);

      await openApp(tester);

      final bowlName = find.bySemanticsLabel(bowl.title.resolve('az'));
      final menemenName = find.bySemanticsLabel(menemen.title.resolve('az'));
      expect(bowlName, findsOneWidget);
      expect(menemenName, findsNothing);
    });

    testWidgets('the button on the last page asks for the body', (
      tester,
    ) async {
      await openApp(tester);

      await tester.tap(find.text('Növbəti'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Növbəti'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Başla'));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsNothing);
      expect(find.byType(BodyScreen), findsOneWidget);
    });

    testWidgets('swiping turns the page', (tester) async {
      await openApp(tester);

      await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Səhifə 2 / 3'), findsOneWidget);
    });

    testWidgets('Skip asks for the body, and that can be skipped too', (
      tester,
    ) async {
      await openApp(tester);

      await tester.tap(find.text('Keç'));
      await tester.pumpAndSettle();
      expect(find.byType(BodyScreen), findsOneWidget);

      await tester.ensureVisible(find.text('İndi yox'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('İndi yox'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('the switch changes the language at once', (tester) async {
      await openApp(tester);

      await tester.tap(_language('Русский'));
      await tester.pumpAndSettle();

      expect(find.text('Далее'), findsOneWidget);
      expect(
        tester.getSemantics(_language('Русский')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
      expect(
        tester.getSemantics(_language('Azərbaycanca')),
        isSemantics(isButton: true, isSelected: false, hasTapAction: true),
      );
    });

    testWidgets('every button is big enough and labeled', (tester) async {
      await openApp(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
  });
}
