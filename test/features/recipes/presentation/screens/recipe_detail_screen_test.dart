import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/presentation/widgets/ingredient_row.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_actions.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_error.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_loading.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_header_photo.dart';

import 'discover_test_repositories.dart';
import 'recipe_detail_test_helpers.dart';

void main() {
  group('RecipeDetailScreen', () {
    testWidgets('shows the recipe from the seed', (tester) async {
      final plov = await seedRecipe('shah-plov');
      await openRecipe(tester);

      expect(find.byType(RecipeHeaderPhoto), findsOneWidget);
      expect(find.text('Şah plov'), findsOneWidget);
      expect(
        find.text('Azərbaycan · ${plov.timeMinutes} dəq · Orta'),
        findsOneWidget,
      );
      expect(find.text('${plov.servings}'), findsOneWidget);
      expect(
        find.byType(IngredientRow),
        findsNWidgets(plov.ingredients.length),
      );
      expect(
        find.text('${plov.ingredients.length} məhsulu səbətə at'),
        findsOneWidget,
      );
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('shows the seed numbers per serving in $language', (
        tester,
      ) async {
        final plov = await seedRecipe('shah-plov');
        final perServing = NutritionCalculator.perServing(plov);
        final number = NumberFormat.decimalPattern(language);

        await openRecipe(tester, language: language);

        expect(
          find.text(number.format(perServing.calories.round())),
          findsOneWidget,
        );
        final grams = {'az': 'q', 'ru': 'г', 'en': 'g'}[language];
        for (final macro in [
          perServing.carbs,
          perServing.protein,
          perServing.fat,
        ]) {
          expect(
            find.text('${number.format(macro.round())} $grams'),
            findsWidgets,
          );
        }
      });
    }

    testWidgets('writes Russian amounts with plurals and halves', (
      tester,
    ) async {
      await openRecipe(tester, language: 'ru');

      // 7 sheets of lavash for 6 servings.
      expect(find.text('7 листов'), findsOneWidget);

      final fewer = find.bySemanticsLabel('Меньше порций');
      await tester.tap(fewer);
      await tester.tap(fewer);
      await tester.pumpAndSettle();

      // 7 × 4 / 6 = 4.67, rounded to the nearest quarter.
      expect(find.text('4\u00A03/4 листа'), findsOneWidget);
    });

    testWidgets('says when the recipe does not exist', (tester) async {
      await openRecipe(tester, id: 'no-such-dish');

      expect(find.text('Bu resept tapılmadı.'), findsOneWidget);
      expect(find.text('Yenidən cəhd et'), findsNothing);
    });

    testWidgets('shows an error with a retry that works', (tester) async {
      final flaky = FlakyRepository();
      await openRecipe(tester, recipes: flaky);

      expect(find.byType(RecipeDetailError), findsOneWidget);
      expect(find.text('Resepti yükləmək alınmadı.'), findsOneWidget);

      flaky.failing = false;
      await tester.tap(find.text('Yenidən cəhd et'));
      await tester.pumpAndSettle();

      expect(find.text('Şah plov'), findsOneWidget);
    });

    testWidgets('shows still shapes while loading', (tester) async {
      await openRecipe(tester, recipes: SlowRepository());

      expect(find.byType(RecipeDetailLoading), findsOneWidget);
      expect(find.bySemanticsLabel('Resept yüklənir'), findsOneWidget);
    });

    testWidgets('buttons are big enough to tap', (tester) async {
      await openRecipe(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    });

    for (final size in [const Size(390, 844), const Size(360, 640)]) {
      for (final language in ['az', 'ru', 'en']) {
        testWidgets('fits a ${size.width.round()}×${size.height.round()} phone '
            'in $language', (tester) async {
          setScreen(tester, size);
          await openRecipe(tester, language: language);

          // The last ingredient scrolls above the bottom buttons.
          final last = find.byType(IngredientRow).last;
          await tester.scrollUntilVisible(last, 200);
          await tester.drag(
            find.byType(SingleChildScrollView).last,
            const Offset(0, -500),
          );
          await tester.pumpAndSettle();

          expect(
            tester.getRect(last).bottom,
            lessThanOrEqualTo(tester.getRect(find.byType(RecipeActions)).top),
          );
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
