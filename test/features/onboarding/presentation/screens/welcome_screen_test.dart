import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/widgets/recipe_photo.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/onboarding/presentation/widgets/pulse_knob.dart';
import 'package:mise/features/onboarding/presentation/widgets/splash_overlay.dart';
import 'package:mise/features/onboarding/presentation/widgets/start_cooking_button.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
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

// The numbers are calculated from the seed, never typed in.
Future<Nutrition> _shahPlovPerServing() async {
  final result = await seededRecipeRepository().recipeById('shah-plov');

  return switch (result) {
    Ok(:final value) => NutritionCalculator.perServing(value),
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

    testWidgets('shows the Shah plov photo at the design size on 390 px', (
      tester,
    ) async {
      _setScreen(tester, const Size(390, 844));

      await openApp(tester);

      final photo = tester.widget<RecipePhoto>(find.byType(RecipePhoto));
      expect(photo.image, 'assets/images/recipes/shah-plov.jpg');
      // getRect includes the FittedBox scaling; getSize would not.
      final rect = tester.getRect(find.byType(RecipePhoto));
      expect(rect.width, closeTo(WelcomeLayout.plateSize, 0.5));
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('tags show the seed numbers per serving in $language', (
        tester,
      ) async {
        final perServing = await _shahPlovPerServing();
        final number = NumberFormat.decimalPattern(language);

        await openApp(tester, language: language);

        final kcal = number.format(perServing.calories.round());
        final protein = number.format(perServing.protein.round());
        expect(find.textContaining(kcal), findsOneWidget);
        expect(find.textContaining(protein), findsOneWidget);
      });
    }

    testWidgets('Start cooking opens Discover', (tester) async {
      await openApp(tester);

      await tester.tap(find.text('Bişirməyə başla'));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsNothing);
      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('sliding the knob to the end opens Discover', (tester) async {
      await openApp(tester);

      final trackWidth = tester.getSize(find.byType(StartCookingButton)).width;
      await tester.drag(find.byType(PulseKnob), Offset(trackWidth, 0));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsNothing);
      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('a short slide springs back and stays on Welcome', (
      tester,
    ) async {
      await openApp(tester);
      final knobStart = tester.getTopLeft(find.byType(PulseKnob));

      await tester.drag(find.byType(PulseKnob), const Offset(40, 0));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsOneWidget);
      expect(tester.getTopLeft(find.byType(PulseKnob)), knobStart);
    });

    testWidgets('Skip opens Discover', (tester) async {
      await openApp(tester);

      await tester.tap(find.text('Keç'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscoverScreen), findsOneWidget);
    });

    testWidgets('the switch changes the language at once', (tester) async {
      await openApp(tester);

      await tester.tap(_language('Русский'));
      await tester.pumpAndSettle();

      expect(find.text('Начать готовить'), findsOneWidget);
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

    testWidgets('the splash is skipped when animations are off', (
      tester,
    ) async {
      await openApp(tester);

      final splash = find.descendant(
        of: find.byType(SplashOverlay),
        matching: find.byType(IgnorePointer),
      );
      expect(splash, findsNothing);
    });
  });

  group('WelcomeScreen with animations on', () {
    testWidgets('the splash plays, then gets out of the way', (tester) async {
      await tester.pumpWidget(testApp());

      final splash = find.descendant(
        of: find.byType(SplashOverlay),
        matching: find.byType(IgnorePointer),
      );
      expect(splash, findsOneWidget);

      // Long enough for the splash, the plate, the headline and the tags.
      await tester.pump(const Duration(seconds: 3));

      expect(splash, findsNothing);
      expect(tester.takeException(), isNull);

      // The loops never end, so the test removes the screen itself.
      await tester.pumpWidget(const SizedBox());
    });
  });
}
