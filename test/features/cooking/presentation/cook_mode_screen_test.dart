import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/cooking/presentation/cook_mode_screen.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_body.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_timer.dart';
import 'package:nush/features/cooking/presentation/widgets/done_morph.dart';
import 'package:nush/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:nush/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:nush/features/stories/presentation/screens/cooked_share_screen.dart';

import '../../../app/open_app.dart';
import '../../../app/seeded_recipe_repository.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import 'cook_test_helpers.dart';

class _MockRecipes extends Mock implements RecipeRepository;

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  group('CookModeScreen', () {
    testWidgets('How to make on the recipe opens it, and Close returns', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openRecipe(tester);
      await _tap(tester, 'Necə bişirilir');

      expect(find.byType(CookModeScreen), findsOneWidget);
      expect(find.text('1 / 6'), findsOneWidget);
      expect(find.text('30:00'), findsOneWidget);

      await tester.tap(buttonNamed('Bişirməni bağla'));
      await tester.pumpAndSettle();

      expect(find.byType(CookModeScreen), findsNothing);
      expect(find.byType(RecipeDetailScreen), findsOneWidget);
    });

    testWidgets('Close goes to the recipe when opened from a link', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openCook(tester);
      await tester.tap(buttonNamed('Bişirməni bağla'));
      await tester.pumpAndSettle();

      expect(find.byType(RecipeDetailScreen), findsOneWidget);
    });

    testWidgets(
      'moves through the steps to Done, then sharing, then the diary',
      (tester) async {
        final plov = await seedRecipe('shah-plov');
        setScreen(tester, const Size(390, 844));
        await openCook(tester);

        for (final step in plov.steps.take(plov.steps.length - 1)) {
          expect(find.text(step.title.az), findsOneWidget);
          await _tap(tester, 'Növbəti addım');
        }

        expect(find.text(plov.steps.last.title.az), findsOneWidget);
        expect(find.byType(DoneMorph), findsOneWidget);

        await tester.tap(buttonNamed('Əvvəlki addım'));
        await tester.pumpAndSettle();
        expect(find.text('5 / 6'), findsOneWidget);

        await _tap(tester, 'Növbəti addım');
        await _tap(tester, 'Hazırdır · gündəliyə yaz');
        expect(find.byType(CookedShareScreen), findsOneWidget);
        expect(find.text('Bitdi · 6 addım'), findsOneWidget);

        await tester.tap(buttonNamed('Bağla'));
        await tester.pumpAndSettle();
        expect(find.byType(DiaryScreen), findsOneWidget);
      },
    );

    testWidgets('swiping changes the step', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openCook(tester);

      await tester.fling(find.byType(CookBody), const Offset(-200, 0), 900);
      await tester.pumpAndSettle();
      expect(find.text('2 / 6'), findsOneWidget);

      await tester.fling(find.byType(CookBody), const Offset(200, 0), 900);
      await tester.pumpAndSettle();
      expect(find.text('1 / 6'), findsOneWidget);
    });

    testWidgets('the timer runs, pauses, finishes and resets on a new step', (
      tester,
    ) async {
      setScreen(tester, const Size(390, 844));
      await openCook(tester);

      await tester.tap(find.text('Başla'));
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('29:58'), findsOneWidget);
      expect(find.text('Bişir'), findsOneWidget);

      await _tap(tester, 'Fasilə');
      await tester.pump(const Duration(seconds: 5));
      expect(find.text('29:58'), findsOneWidget);

      await tester.tap(find.text('Davam'));
      await tester.pump(const Duration(minutes: 30));
      expect(find.text('00:00'), findsOneWidget);
      expect(find.text('Vaxt bitdi'), findsOneWidget);
      expect(find.text('Yenidən'), findsOneWidget);

      // Starts the timer again, then leaves the step while it runs.
      await tester.tap(find.text('Yenidən'));
      await tester.pump(const Duration(seconds: 1));
      await _tap(tester, 'Növbəti addım');
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('07:00'), findsOneWidget);
      expect(find.text('Başla'), findsOneWidget);
    });

    testWidgets('closing while the timer runs stops the clock', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openCook(tester);
      await tester.tap(find.text('Başla'));
      await tester.pump(const Duration(seconds: 1));

      // A clock that kept running would fail the test as a pending timer.
      await tester.tap(buttonNamed('Bişirməni bağla'));
      await tester.pumpAndSettle();
      expect(find.byType(CookModeScreen), findsNothing);
    });

    testWidgets('a step without a time shows no timer', (tester) async {
      setScreen(tester, const Size(390, 844));
      await openCook(tester, id: 'qutab-greens');
      expect(find.byType(CookTimer), findsOneWidget);

      await _tap(tester, 'Növbəti addım');
      expect(find.byType(CookTimer), findsNothing);
    });

    testWidgets('an unknown recipe says so, without Retry', (tester) async {
      await openCook(tester, id: 'nothing');

      expect(find.text('Bu resept tapılmadı.'), findsOneWidget);
      expect(find.text('Yenidən cəhd et'), findsNothing);
      expect(buttonNamed('Bişirməni bağla'), findsOneWidget);
    });

    testWidgets('a failed load can be tried again', (tester) async {
      final recipes = _MockRecipes();
      final seed = seededRecipeRepository();
      when(recipes.kitchens).thenAnswer((_) => seed.kitchens());
      when(recipes.recipes).thenAnswer((_) => seed.recipes());
      when(() => recipes.recipeById(any())).thenAnswer(
        (call) => seed.recipeById(call.positionalArguments.first as String),
      );
      when(() => recipes.recipeSteps(any()))
          .thenAnswer((_) async => const Err(NetworkFailure()));
      await openCook(tester, recipes: recipes);
      expect(find.textContaining('internet lazımdır'), findsOneWidget);

      when(() => recipes.recipeSteps(any())).thenAnswer(
        (call) => seed.recipeSteps(call.positionalArguments.first as String),
      );
      await _tap(tester, 'Yenidən cəhd et');
      expect(find.text('1 / 6'), findsOneWidget);
    });

    testWidgets('plays its animations without errors', (tester) async {
      setScreen(tester, const Size(390, 844));
      await tester.pumpWidget(testApp(language: 'az'));
      goToCook(tester, 'menemen');
      for (var frame = 0; frame < 20; frame++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.tap(find.text('Başla'));
      for (var step = 0; step < 2; step++) {
        await tester.tap(find.text('Növbəti addım'));
        for (var frame = 0; frame < 12; frame++) {
          await tester.pump(const Duration(milliseconds: 60));
        }
      }

      expect(find.text('Hazırdır · gündəliyə yaz'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 3));
    });
  });
}
