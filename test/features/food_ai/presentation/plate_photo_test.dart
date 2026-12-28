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

  Future<void> tapOurServing(WidgetTester tester) async {
    await tester.ensureVisible(find.textContaining('Bizim 1 porsiya'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Bizim 1 porsiya'));
    await tester.pumpAndSettle();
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
    expect(find.bySemanticsLabel('≈447 kkal'), findsOneWidget);
    expect(find.text('Bizim 1 porsiya'), findsNothing);

    await tapText(tester, 'Gündəliyə əlavə et');
    expect(find.byType(DiaryScreen), findsOneWidget);
    expect(find.text('≈447 kkal'), findsOneWidget);

    // One day's plate doesn't fill up "My meals".
    await tapText(tester, 'Əlavə et');
    expect(find.text('Mənim yeməklərim'), findsNothing);
  });

  testWidgets('our serving comes in beside the plate, and back', (
    tester,
  ) async {
    await takePlatePhoto(tester, FakeFoodAi(plateAnswer: const Ok(plov)));
    expect(find.byType(OwnMealScreen), findsOneWidget);
    expect(find.text('≈10 q'), findsOneWidget);
    expect(find.text('Kərə yağı'), findsOneWidget);

    // Our plov is cooked with ghee, so the butter isn't counted beside it.
    await tapOurServing(tester);
    expect(find.text('≈10 q'), findsNothing);
    expect(find.text('Kərə yağı'), findsNothing);
    expect(find.text('Əridilmiş yağ'), findsOneWidget);

    await tapOurServing(tester);
    expect(find.text('≈10 q'), findsOneWidget);
    expect(find.text('Kərə yağı'), findsOneWidget);
    expect(find.text('Əridilmiş yağ'), findsNothing);
  });

  testWidgets('an ingredient is swapped and keeps its weight', (tester) async {
    await takePlatePhoto(tester, FakeFoodAi(plateAnswer: const Ok(plov)));
    await tester.ensureVisible(find.bySemanticsLabel('Kərə yağı: əvəz et'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Kərə yağı: əvəz et'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText).last, 'qatıq');
    await tester.pumpAndSettle();
    await tapText(tester, 'Qatıq');

    expect(find.text('Kərə yağı'), findsNothing);
    expect(find.text('≈10 q'), findsOneWidget);
  });

  testWidgets('a written correction replaces the result', (tester) async {
    final ai = FakeFoodAi(plateAnswer: const Ok(plov))
      ..fixAnswer = const Ok(buckwheat);
    await takePlatePhoto(tester, ai);

    await tapText(tester, 'Nəticəni düzəlt');
    await tester.enterText(find.byType(EditableText).last, 'qarabaşaqdır');
    await tapText(tester, 'Göndər');

    expect(ai.note, 'qarabaşaqdır');
    expect(ai.asked, 2);
    expect(find.bySemanticsLabel('≈447 kkal'), findsOneWidget);
    expect(find.text('≈390 q'), findsOneWidget);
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
    expect(find.byType(OwnMealScreen), findsOneWidget);
  });
}
