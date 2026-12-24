import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/presentation/screens/discover_screen.dart';
import 'package:nush/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_error.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_loading.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/recipes/presentation/widgets/section_button.dart';

import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';
import 'discover_test_repositories.dart';

void main() {
  group('DiscoverScreen', () {
    testWidgets('starts with the headline and the bowls', (tester) async {
      await openDiscover(tester);

      expect(find.text('Salam!'), findsOneWidget);
      expect(find.text('Hər istəyə\ndadlı reseptlər'), findsOneWidget);
      expect(deckDishes(tester), ['salmon-poke-bowl', 'black-bean-bowl']);
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('cards show the seed numbers per serving in $language', (
        tester,
      ) async {
        await openDiscover(tester, language: language);
        final number = NumberFormat.decimalPattern(language);
        final cards = tester.widgetList<RecipePhotoCard>(
          find.byType(RecipePhotoCard),
        );

        for (final card in cards) {
          final recipe = card.recipe;
          final serving = NutritionCalculator.perServing(recipe);
          final kcal = number.format(serving.calories.round());
          final protein = number.format(serving.protein.round());

          expect(find.text(recipe.title.resolve(language)), findsOneWidget);
          expect(
            find.textContaining(
              RegExp('^$kcal .* · ${recipe.timeMinutes} .* · $protein '),
            ),
            findsOneWidget,
          );
        }
      });
    }

    testWidgets('tapping a card opens its recipe', (tester) async {
      await openDiscover(tester);

      await tester.tap(find.text('Havay pokesi'));
      await tester.pumpAndSettle();

      expect(find.byType(RecipeDetailScreen), findsOneWidget);
      expect(find.text('Havay pokesi'), findsOneWidget);
    });

    testWidgets('has no search field of its own: search is in the tab bar', (
      tester,
    ) async {
      await openDiscover(tester);

      final field = find.descendant(
        of: find.byType(DiscoverScreen),
        matching: find.byType(TextField),
      );
      expect(field, findsNothing);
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
      expect(find.byType(RecipePhotoCard), findsWidgets);
    });

    testWidgets('without internet, the error says so', (tester) async {
      await openApp(
        tester,
        route: AppRoute.discover,
        recipes: FlakyRepository(failure: const NetworkFailure()),
      );

      expect(find.textContaining('internet lazımdır'), findsOneWidget);
    });

    testWidgets('the cards come in with animations on', (tester) async {
      usePhone(tester);
      await tester.pumpWidget(testApp(language: 'az'));
      goTo(tester, AppRoute.discover);
      for (var frame = 0; frame < 40; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      await tester.ensureVisible(find.byType(SectionButton));
      await tester.pump();
      await tester.tap(find.byType(SectionButton));
      for (var frame = 0; frame < 10; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.tap(sectionTile('Fit'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 100));

      // The old cards are gone at once, so no dish is on screen twice.
      expect(deckDishes(tester), ['red-lentil-soup', 'menemen']);
      expect(tester.takeException(), isNull);

      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  });
}
