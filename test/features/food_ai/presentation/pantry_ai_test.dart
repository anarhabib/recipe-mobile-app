import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/nutrition/presentation/screens/own_meal_screen.dart';
import 'package:nush/features/pantry/presentation/screens/pantry_screen.dart';

import '../../../app/fake_food_ai.dart';
import '../../../app/open_app.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import 'food_ai_test_helpers.dart';

void main() {
  testWidgets('the fridge fills the pantry without what was wrong', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    setScreen(tester, const Size(390, 844));
    await openWithAi(
      tester,
      AppRoute.pantry,
      FakeFoodAi(
        fridgeAnswer: const Ok(
          FridgeScan(seenIds: {'eggs', 'tomato', 'butter'}),
        ),
      ),
      store: phone,
    );
    await tapText(tester, 'Əlavə et');
    await tapText(tester, 'Soyuducunun şəkli');
    await tapText(tester, 'Şəkil çək');
    expect(find.text('3 məhsulu əlavə et'), findsOneWidget);

    await tapText(tester, 'Pomidor');
    await tester.ensureVisible(find.text('2 məhsulu əlavə et'));
    await tester.tap(find.text('2 məhsulu əlavə et'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.byType(PantryScreen), findsOneWidget);
    expect(phone.read(StoreKey.pantry), contains('eggs'));
    expect(phone.read(StoreKey.pantry), isNot(contains('tomato')));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('a food we do not have is named before the own meal', (
    tester,
  ) async {
    const sushi = PlateGuess(
      recipeId: null,
      portion: 1,
      name: 'Suşi',
      lines: [GuessedLine(ingredientId: 'eggs', grams: 50)],
      missing: ['Nori'],
    );
    setScreen(tester, const Size(360, 640));
    final ai = FakeFoodAi(plateAnswer: const Ok(sushi));
    await openWithAi(tester, AppRoute.platePhoto, ai);
    await tapText(tester, 'Şəkil çək');

    expect(find.text('Nori'), findsOneWidget);
    expect(find.text('Bunlar siyahımızda yoxdur'), findsOneWidget);
    expect(find.byType(OwnMealScreen), findsNothing);

    await tapText(tester, 'Davam et');

    expect(find.byType(OwnMealScreen), findsOneWidget);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('the pages fit small phones in $language with large text', (
      tester,
    ) async {
      setScreen(tester, const Size(360, 640));
      final ai = FakeFoodAi(
        plateAnswer: const Ok(plov),
        fridgeAnswer: const Ok(FridgeScan(seenIds: {'eggs', 'tomato'})),
      );
      await openWithAi(
        tester,
        AppRoute.platePhoto,
        ai,
        store: phoneWithEggs(),
        language: language,
      );
      // After Welcome, which has its own test.
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      for (final route in [AppRoute.platePhoto, AppRoute.fridgePhoto]) {
        goTo(tester, route);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final button = switch (language) {
          'az' => 'Şəkil çək',
          'ru' => 'Сфотографировать',
          _ => 'Take a photo',
        };
        await tapText(tester, button);
        expect(tester.takeException(), isNull);
      }
      expect(ai.asked, 2);
    });
  }
}
