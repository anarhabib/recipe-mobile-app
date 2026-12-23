import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:nush/features/nutrition/presentation/screens/own_meal_screen.dart';

import '../../../app/fake_food_ai.dart';
import '../../../app/open_app.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import 'food_ai_test_helpers.dart';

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

  Future<void> takePlatePhoto(WidgetTester tester, FakeFoodAi ai) async {
    setScreen(tester, const Size(390, 844));
    await openWithAi(tester, AppRoute.diary, ai);
    await tapText(tester, 'Əlavə et');
    await tapText(tester, 'Şəkil çək');
    await tapText(tester, 'Şəkil çək');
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
}
