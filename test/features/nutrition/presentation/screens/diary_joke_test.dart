import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/dtos/goal_rows.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

import '../../../../app/open_app.dart';
import '../../example_week.dart';

final Finder _joke = find.byIcon(Icons.sentiment_satisfied_alt_rounded);

/// A Thursday that starts with kuku, which has few vegetables.
Future<void> _open(
  WidgetTester tester, {
  String language = 'az',
  bool isOn = true,
}) async {
  tester.view
    ..physicalSize = const Size(360, 780)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final phone = MemoryLocalStore();
  const goals = DailyGoals(picked: {.calories: 1550});
  await phone.write(StoreKey.dailyGoals, jsonEncode(GoalRows.of(goals)));
  await phone.write(StoreKey.foodJokes, '$isOn');
  final today = DateTime(2026, 12, 17);

  await openApp(
    tester,
    language: language,
    route: AppRoute.diary,
    store: phone,
    clock: () => today,
    mealLogs: ExampleWeek(today: today),
  );
}

void main() {
  testWidgets('today shows the joke, other days do not', (tester) async {
    await _open(tester);
    expect(_joke, findsOneWidget);

    await tester.tap(find.byType(WeekDay).first);
    await tester.pumpAndSettle();
    expect(_joke, findsNothing);
  });

  testWidgets('the switch on the goals page takes it away', (tester) async {
    await _open(tester);
    goTo(tester, AppRoute.goals);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Məzəli qeydlər'));
    await tester.tap(find.text('Məzəli qeydlər'));
    goTo(tester, AppRoute.diary);
    await tester.pumpAndSettle();

    expect(_joke, findsNothing);
  });

  testWidgets('switched off before, there is none', (tester) async {
    await _open(tester, isOn: false);

    expect(_joke, findsNothing);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('fits very large text in $language', (tester) async {
      await _open(tester, language: language);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }
}
