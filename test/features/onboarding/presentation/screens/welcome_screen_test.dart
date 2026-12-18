import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/onboarding/presentation/widgets/pulse_knob.dart';
import 'package:mise/features/onboarding/presentation/widgets/splash_overlay.dart';
import 'package:mise/features/onboarding/presentation/widgets/start_cooking_button.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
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

    testWidgets('the poke bowl photo from the seed fills the screen', (
      tester,
    ) async {
      final bowl = await _seedRecipe('salmon-poke-bowl');
      _setScreen(tester, const Size(390, 844));

      await openApp(tester);

      final photo = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == bowl.image,
      );
      expect(photo, findsOneWidget);
      expect(tester.getSize(photo), const Size(390, 844));
      // Screen readers name it from the seed, in the app's language.
      expect(find.bySemanticsLabel(bowl.title.resolve('az')), findsOneWidget);
    });

    testWidgets('the headline holds two dish photos', (tester) async {
      await openApp(tester);

      for (final image in WelcomeLayout.chipPhotos) {
        final chip = find.byWidgetPredicate(
          (widget) =>
              widget is Image &&
              widget.image is ResizeImage &&
              (widget.image as ResizeImage).imageProvider == AssetImage(image),
        );
        expect(chip, findsOneWidget);
        expect(tester.getSize(chip).width, WelcomeLayout.chipSize);
      }
    });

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
