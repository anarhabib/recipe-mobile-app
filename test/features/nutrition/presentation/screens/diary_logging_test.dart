import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_loading.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

import '../../../../app/open_app.dart';
import '../../../../app/swipe_away.dart';
import '../../../cooking/presentation/cook_test_helpers.dart';
import '../../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

/// Real meals: logged on Recipe detail or in How to make, shown in the Diary.
void main() {
  // A Friday, at lunch.
  final friday = DateTime(2026, 12, 18, 13);

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> finishMenemen(WidgetTester tester) async {
    goToCook(tester, 'menemen');
    await tester.pumpAndSettle();
    while (find.text('Növbəti addım').evaluate().isNotEmpty) {
      await tapText(tester, 'Növbəti addım');
    }
    await tapText(tester, 'Hazırdır · gündəliyə yaz');
    // The share page comes first, and closing it opens the diary.
    await tester.tap(buttonNamed('Bağla'));
    await tester.pumpAndSettle();
  }

  void leaveAndReturn(WidgetTester tester) {
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
  }

  testWidgets('Log on a recipe writes one serving, then opens the Diary', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await openRecipe(tester, clock: () => friday);
    await tapText(tester, 'Gündəliyə yaz · 1 porsiya');
    expect(find.text('Gündəliyə yaz · 1 porsiya'), findsNothing);

    await tapText(tester, 'Gündəlikdədir · Bax');

    expect(find.byType(DiaryScreen), findsOneWidget);
    expect(find.text('1 qeyd'), findsOneWidget);
    expect(find.text('Nahar'), findsOneWidget);
    final row = tester.widget<MealRow>(find.byType(MealRow));
    expect(row.meal.recipe?.id, 'shah-plov');
    expect(row.meal.log.servings, 1);
  });

  testWidgets('Done shows the new meal, also when another day was picked', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.diary, clock: () => friday);
    expect(find.byType(MealRow), findsNothing);

    await tester.tap(find.byType(WeekDay).first);
    await tester.pumpAndSettle();
    await finishMenemen(tester);

    expect(find.text('18 dekabr, cümə'), findsOneWidget);
    expect(find.byType(MealRow), findsOneWidget);
  });

  testWidgets('a meal survives a restart, and the cross removes it', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    Future<void> start() async {
      await tester.pumpWidget(const SizedBox());
      await openApp(
        tester,
        route: AppRoute.diary,
        clock: () => friday,
        store: phone,
      );
    }

    setScreen(tester, const Size(390, 844));
    await start();
    await finishMenemen(tester);
    await start();
    expect(find.byType(MealRow), findsOneWidget);

    await swipeAway(tester, find.byType(MealRow));
    expect(find.byType(MealRow), findsNothing);

    await start();
    expect(find.byType(MealRow), findsNothing);
  });

  testWidgets('coming back on the next day shows the new day', (tester) async {
    var now = friday;
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.diary, clock: () => now);

    now = DateTime(2026, 12, 19, 8);
    leaveAndReturn(tester);
    await tester.pumpAndSettle();

    expect(find.text('19 dekabr, şənbə'), findsOneWidget);
  });

  testWidgets('coming back on the same day keeps the picked day', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.diary, clock: () => friday);
    await tester.tap(find.byType(WeekDay).first);
    await tester.pumpAndSettle();

    leaveAndReturn(tester);
    for (var frame = 0; frame < 5; frame++) {
      await tester.pump();
      expect(find.byType(DiaryLoading), findsNothing);
    }

    expect(find.text('14 dekabr, bazar ertəsi'), findsOneWidget);
  });
}
