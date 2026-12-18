import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/core/widgets/food_plate.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/onboarding/presentation/widgets/pulse_knob.dart';
import 'package:mise/features/onboarding/presentation/widgets/splash_overlay.dart';
import 'package:mise/features/onboarding/presentation/widgets/start_cooking_button.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../../../../app/open_app.dart';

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

    testWidgets('draws the plate at the design size on a 390 px phone', (
      tester,
    ) async {
      _setScreen(tester, const Size(390, 844));

      await openApp(tester);

      // getRect includes the FittedBox scaling; getSize would not.
      final plate = tester.getRect(find.byType(FoodPlate));
      expect(plate.width, closeTo(WelcomeLayout.plateSize, 0.5));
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
      await tester.pumpWidget(const ProviderScope(child: App()));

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
