import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/own_meal_screen.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';

import '../../../../app/open_app.dart';
import '../../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

/// An own meal: put together on its page, logged, and logged again from the
/// Add sheet.
void main() {
  // A Friday, at lunch.
  final friday = DateTime(2026, 12, 18, 13);

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> openOwnMeal(WidgetTester tester) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.diary, clock: () => friday);
    await tapText(tester, 'Əlavə et');
    await tapText(tester, 'Öz yeməyim');
  }

  Future<void> addIngredient(
    WidgetTester tester,
    String query,
    String name,
  ) async {
    await tester.ensureVisible(find.text('İnqrediyent əlavə et'));
    await tapText(tester, 'İnqrediyent əlavə et');
    await tester.enterText(find.byType(TextField).last, query);
    await tester.pumpAndSettle();
    await tapText(tester, name);
    await tapText(tester, 'Hazırdır');
  }

  testWidgets('a new meal is saved and logged for now, with ≈', (tester) async {
    await openOwnMeal(tester);
    expect(find.byType(OwnMealScreen), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Pendir');
    // Motal is approximate: 265 kcal in 100 g, the amount a line starts at.
    await addIngredient(tester, 'motal', 'Motal pendiri');
    expect(find.text('Motal pendiri ≈'), findsOneWidget);
    expect(find.text('Hamısı ≈265 kkal'), findsOneWidget);

    await tester.ensureVisible(find.text('Gündəliyə əlavə et'));
    await tapText(tester, 'Gündəliyə əlavə et');

    expect(find.byType(DiaryScreen), findsOneWidget);
    expect(find.text('Nahar · Öz yeməyim'), findsOneWidget);
    expect(find.text('Pendir'), findsOneWidget);
    expect(find.text('≈265 kkal'), findsOneWidget);
  });

  testWidgets('a saved meal is logged again from the Add sheet', (
    tester,
  ) async {
    await openOwnMeal(tester);
    await tester.enterText(find.byType(TextField).first, 'Yulaf');
    await addIngredient(tester, 'yulaf', 'Yulaf ləpəsi (quru)');
    await tester.ensureVisible(find.text('Gündəliyə əlavə et'));
    await tapText(tester, 'Gündəliyə əlavə et');

    await tapText(tester, 'Əlavə et');
    expect(find.text('Mənim yeməklərim'), findsOneWidget);
    expect(find.text('379 kkal · 1 porsiya'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Yulaf: 1 porsiyanı gündəliyə yaz'));
    await tester.pumpAndSettle();

    expect(find.byType(MealRow), findsNWidgets(2));
  });

  testWidgets('saving asks for a name and an ingredient', (tester) async {
    await openOwnMeal(tester);
    await tester.ensureVisible(find.text('Gündəliyə əlavə et'));
    await tapText(tester, 'Gündəliyə əlavə et');

    expect(find.byType(OwnMealScreen), findsOneWidget);
    expect(
      find.text('Yeməyə ad ver və ən azı bir inqrediyent əlavə et.'),
      findsOneWidget,
    );
  });
}
