import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/food_ai_problem.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/food_ai/domain/entities/guessed_line.dart';
import 'package:mise/features/food_ai/domain/entities/meal_idea.dart';
import 'package:mise/features/food_ai/domain/entities/plate_guess.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/own_meal_screen.dart';
import 'package:mise/features/pantry/presentation/screens/pantry_screen.dart';

import '../../../app/fake_food_ai.dart';
import '../../../app/open_app.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

void main() {
  const buckwheat = PlateGuess(
    recipeId: null,
    portion: 1,
    name: 'Toyuqlu qarabaşaq',
    lines: [
      GuessedLine(ingredientId: 'cooked-buckwheat', grams: 180),
      GuessedLine(ingredientId: 'cooked-chicken-breast', grams: 120),
      GuessedLine(ingredientId: 'cucumber', grams: 80),
      GuessedLine(ingredientId: 'butter', grams: 10),
    ],
  );
  const plov = PlateGuess(
    recipeId: 'shah-plov',
    portion: 1.5,
    name: 'Şah plov',
    lines: [GuessedLine(ingredientId: 'butter', grams: 10)],
  );
  const idea = MealIdea(
    name: 'Tavada toyuq',
    servings: 2,
    lines: [
      GuessedLine(ingredientId: 'eggs', grams: 100),
      GuessedLine(ingredientId: 'butter', grams: 10),
    ],
    steps: ['Yağı qızdır.', 'Yumurtanı tam bişir.'],
  );

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester,
    AppRoute route,
    FakeFoodAi ai, {
    MemoryLocalStore? store,
    String? language,
  }) {
    return openApp(
      tester,
      route: route,
      store: store,
      language: language,
      foodAi: ai,
      takeFoodPhoto: fakeFoodCamera(),
      features: {Feature.platePhoto, Feature.fridgePhoto, Feature.pantryIdea},
    );
  }

  Future<void> takePlatePhoto(WidgetTester tester, FakeFoodAi ai) async {
    setScreen(tester, const Size(390, 844));
    await open(tester, AppRoute.diary, ai);
    await tapText(tester, 'Əlavə et');
    await tapText(tester, 'Şəkil çək');
    await tapText(tester, 'Şəkil çək');
  }

  MemoryLocalStore phoneWithEggs() {
    return MemoryLocalStore({StoreKey.pantry: '["eggs"]'});
  }

  testWidgets('without the switch there is no way in', (tester) async {
    await openApp(tester, route: AppRoute.diary);
    await tapText(tester, 'Əlavə et');
    expect(find.text('Öz yeməyim'), findsOneWidget);
    expect(find.text('Şəkil çək'), findsNothing);

    goTo(tester, AppRoute.pantry);
    await tester.pumpAndSettle();
    expect(find.text('Soyuducunun şəkli'), findsNothing);
  });

  testWidgets('another dish opens filled in and is logged with ≈', (
    tester,
  ) async {
    await takePlatePhoto(tester, FakeFoodAi(plateAnswer: const Ok(buckwheat)));

    expect(find.byType(OwnMealScreen), findsOneWidget);
    expect(find.textContaining('tapdıqlarım'), findsOneWidget);
    expect(find.text('Hamısı ≈447 kkal'), findsOneWidget);

    await tapText(tester, 'Gündəliyə əlavə et');
    expect(find.byType(DiaryScreen), findsOneWidget);
    expect(find.text('≈447 kkal'), findsOneWidget);

    // One day's plate doesn't fill up "My meals".
    await tapText(tester, 'Əlavə et');
    expect(find.text('Mənim yeməklərim'), findsNothing);
  });

  testWidgets('our dish is logged with the portion the user sets', (
    tester,
  ) async {
    await takePlatePhoto(tester, FakeFoodAi(plateAnswer: const Ok(plov)));
    expect(find.textContaining('Şah plov?'), findsOneWidget);
    expect(find.text('kkal · 1,5 porsiya'), findsOneWidget);

    await tester.ensureVisible(find.bySemanticsLabel('Yarım porsiya az'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Yarım porsiya az'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Gündəliyə əlavə et');

    expect(find.byType(DiaryScreen), findsOneWidget);
    expect(find.text('953 kkal'), findsOneWidget);
  });

  testWidgets('"another dish" opens the ingredients', (tester) async {
    await takePlatePhoto(tester, FakeFoodAi(plateAnswer: const Ok(plov)));
    await tapText(tester, 'Başqa yeməkdir');

    expect(find.byType(OwnMealScreen), findsOneWidget);
    expect(find.text('Kərə yağı'), findsOneWidget);
  });

  testWidgets('after the last turn the meal can be added by hand', (
    tester,
  ) async {
    final ai = FakeFoodAi(
      plateAnswer: const Err(FoodAiFailure(FoodAiProblem.dailyLimit)),
    );
    await takePlatePhoto(tester, ai);
    expect(find.text('Bugünkü limit bitdi'), findsOneWidget);
    expect(find.text('Yenidən cəhd et'), findsNothing);

    await tapText(tester, 'Əl ilə əlavə et');
    expect(find.byType(OwnMealScreen), findsOneWidget);
    expect(find.textContaining('yeməyim'), findsWidgets);
  });

  testWidgets('a busy AI is asked again with the same photo', (tester) async {
    final ai = FakeFoodAi(
      plateAnswer: const Err(FoodAiFailure(FoodAiProblem.busy)),
    );
    await takePlatePhoto(tester, ai);

    ai.plateAnswer = const Ok(plov);
    await tapText(tester, 'Yenidən cəhd et');
    expect(ai.asked, 2);
    expect(find.textContaining('Şah plov?'), findsOneWidget);
  });

  testWidgets('the fridge fills the pantry without what was wrong', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    setScreen(tester, const Size(390, 844));
    await open(
      tester,
      AppRoute.pantry,
      FakeFoodAi(fridgeAnswer: const Ok({'eggs', 'tomato', 'butter'})),
      store: phone,
    );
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

  testWidgets('an idea shows our numbers and is saved to my meals', (
    tester,
  ) async {
    final phone = phoneWithEggs();
    final ai = FakeFoodAi(ideaAnswer: const Ok(idea));
    setScreen(tester, const Size(390, 844));
    await open(tester, AppRoute.discover, ai, store: phone);
    await tapText(tester, 'Evdəkilərdən');
    await tapText(tester, 'AI ideyası');

    expect(find.text('Tavada toyuq'), findsOneWidget);
    // Two eggs and 10 g of butter for two: (143 + 71.7) / 2.
    expect(find.bySemanticsLabel('107 kkal'), findsOneWidget);
    expect(find.text('Evdə yoxdur'), findsOneWidget);
    expect(ai.asked, 1);

    await tapText(tester, 'Başqa ideya');
    expect(ai.asked, 2);

    await tapText(tester, 'Yeməklərimə yaz');
    expect(phone.read(StoreKey.ownMeals), contains('Tavada toyuq'));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('the pages fit small phones in $language with large text', (
      tester,
    ) async {
      setScreen(tester, const Size(360, 640));
      final ai = FakeFoodAi(
        plateAnswer: const Ok(plov),
        fridgeAnswer: const Ok({'eggs', 'tomato'}),
        ideaAnswer: const Ok(idea),
      );
      await open(
        tester,
        AppRoute.pantryIdea,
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
      expect(ai.asked, 3);
    });
  }
}
