import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_tab.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/widgets/basket_target.dart';
import 'package:mise/core/widgets/recipe_photo.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_error.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:mise/features/recipes/presentation/widgets/kitchen_selector.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_stack.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_hero_card.dart';

import '../../../../app/open_app.dart';
import '../../../../app/seeded_recipe_repository.dart';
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

// Tonight's first recipe, read the way the app reads it.
Future<Recipe> _shahPlov() async {
  final result = await seededRecipeRepository().recipeById('shah-plov');

  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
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

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('shows the seed numbers per serving in $language', (
        tester,
      ) async {
        final plov = await _shahPlov();
        final perServing = NutritionCalculator.perServing(plov);
        final number = NumberFormat.decimalPattern(language);

        await _openDiscover(tester, language: language);

        final kcal = number.format(perServing.calories.round());
        final protein = number.format(perServing.protein.round());
        expect(find.textContaining('${plov.timeMinutes} '), findsOneWidget);
        expect(find.textContaining(kcal), findsOneWidget);
        expect(find.textContaining(protein, findRichText: true), findsWidgets);
      });
    }

    testWidgets("tonight's card shows the dish photo, ready to fly", (
      tester,
    ) async {
      await _openDiscover(tester);

      final card = find.descendant(
        of: find.byType(RecipeHeroCard),
        matching: find.byType(RecipePhoto),
      );
      final photo = tester.widget<RecipePhoto>(card);
      expect(photo.image, 'assets/images/recipes/shah-plov.jpg');
      expect(photo.heroTag, 'photo-shah-plov');
    });

    testWidgets('every kitchen shows a photo of its tonight recipe', (
      tester,
    ) async {
      await _openDiscover(tester);

      final photos = tester.widgetList<RecipePhoto>(
        find.descendant(
          of: find.byType(KitchenSelector),
          matching: find.byType(RecipePhoto),
        ),
      );
      expect(photos.map((photo) => photo.image), [
        'assets/images/recipes/shah-plov.jpg',
        'assets/images/recipes/pesto-gnocchi.jpg',
        'assets/images/recipes/salmon-poke-bowl.jpg',
        'assets/images/recipes/black-bean-bowl.jpg',
        'assets/images/recipes/red-lentil-soup.jpg',
      ]);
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

    testWidgets('has no search field of its own: search is in the tab bar', (
      tester,
    ) async {
      await _openDiscover(tester);

      final field = find.descendant(
        of: find.byType(DiscoverScreen),
        matching: find.byType(TextField),
      );
      expect(field, findsNothing);
      expect(find.byType(RecipeCardStack), findsOneWidget);
    });

    testWidgets('the + sends its dot to the basket tab icon', (tester) async {
      await _openDiscover(tester);
      final container = ProviderScope.containerOf(
        tester.element(find.byType(DiscoverScreen)),
      );

      final basketIcon = container.read(basketTargetProvider).currentContext;
      expect(basketIcon, isNotNull);
      expect(
        find.ancestor(
          of: find.byWidget(basketIcon!.widget),
          matching: find.byType(NavTab),
        ),
        findsOneWidget,
      );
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
