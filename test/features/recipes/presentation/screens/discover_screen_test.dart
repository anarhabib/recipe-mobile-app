import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_stack.dart';

import '../../../../app/open_app.dart';
import 'discover_test_repositories.dart';

Future<void> _openDiscover(WidgetTester tester, {String language = 'az'}) {
  return openApp(tester, language: language, route: AppRoute.discover);
}

// A kitchen in the selector, found by its screen reader name.
Finder _kitchen(String label) {
  return find.descendant(
    of: find.byType(KitchenSelector),
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is Semantics &&
          widget.properties.button == true &&
          widget.properties.label == label,
    ),
  );
}

void _setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  group('DiscoverScreen', () {
    testWidgets("shows the first kitchen and tonight's recipe", (tester) async {
      await _openDiscover(tester);

      expect(find.text('Salam!'), findsOneWidget);
      expect(find.text('Bu axşam: Azərbaycan mətbəxi'), findsOneWidget);
      expect(find.text('Şah plov'), findsOneWidget);
      expect(
        tester.getSemantics(_kitchen('Azərbaycan')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
    });

    testWidgets("shows nutrition worked out from the recipe's ingredients", (
      tester,
    ) async {
      await _openDiscover(tester, language: 'en');

      // Shah plov: 75 min, about 1,090 kcal per serving.
      expect(find.textContaining('75 min ·'), findsOneWidget);
      expect(find.textContaining('kcal', findRichText: true), findsWidgets);
    });

    testWidgets('tapping a kitchen shows its recipe', (tester) async {
      await _openDiscover(tester);

      await tester.tap(_kitchen('İtaliya'));
      await tester.pumpAndSettle();

      expect(find.text('Pesto ilə nyokki'), findsOneWidget);
      expect(find.text('Şah plov'), findsNothing);
      expect(find.text('Bu axşam: İtalyan mətbəxi'), findsOneWidget);
      expect(
        tester.getSemantics(_kitchen('İtaliya')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
    });

    testWidgets('the today card opens the Diary', (tester) async {
      await _openDiscover(tester);

      await tester.ensureVisible(find.text('Bu gün indiyədək'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bu gün indiyədək'));
      await tester.pumpAndSettle();

      expect(find.byType(RecipeCardStack), findsNothing);
      expect(find.text('Gündəlik'), findsNWidgets(2));
    });

    testWidgets('shows shapes while the recipes load', (tester) async {
      await openApp(
        tester,
        route: AppRoute.discover,
        recipes: SlowRepository(),
      );

      expect(find.byType(DiscoverLoading), findsOneWidget);
      expect(find.bySemanticsLabel('Reseptlər yüklənir'), findsOneWidget);
    });

    testWidgets('shows an error with a button that tries again', (
      tester,
    ) async {
      final repository = FlakyRepository();
      await openApp(tester, route: AppRoute.discover, recipes: repository);

      expect(find.byType(DiscoverError), findsOneWidget);
      expect(find.text('Reseptləri yükləmək alınmadı.'), findsOneWidget);

      repository.failing = false;
      await tester.tap(find.text('Yenidən cəhd et'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscoverError), findsNothing);
      expect(find.text('Şah plov'), findsOneWidget);
    });

    testWidgets('every button is big enough and labeled', (tester) async {
      await _openDiscover(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });

    testWidgets('the heart can be liked and unliked', (tester) async {
      await _openDiscover(tester);
      final heart = find.bySemanticsLabel('Resepti saxla');

      await tester.tap(heart);
      await tester.pump();

      expect(tester.getSemantics(heart), isSemantics(isToggled: true));

      await tester.tap(heart);
      await tester.pump();

      expect(
        tester.getSemantics(heart),
        isSemantics(hasToggledState: true, isToggled: false),
      );
    });

    for (final language in ['az', 'ru', 'en']) {
      for (final size in const [Size(390, 844), Size(360, 640)]) {
        testWidgets('every kitchen fits a ${size.width.toInt()}×'
            '${size.height.toInt()} phone in $language', (tester) async {
          _setScreen(tester, size);
          await _openDiscover(tester, language: language);
          final kitchens = find.descendant(
            of: find.byType(KitchenSelector),
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is Semantics && widget.properties.button == true,
            ),
          );

          for (var index = 0; index < 5; index++) {
            await tester.ensureVisible(kitchens.at(index));
            await tester.tap(kitchens.at(index));
            await tester.pumpAndSettle();

            expect(tester.takeException(), isNull);
          }
        });
      }
    }
  });
}
