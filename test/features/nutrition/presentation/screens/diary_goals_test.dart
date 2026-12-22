import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/widgets/goal_weeks_badge.dart';
import 'package:mise/features/nutrition/data/dtos/goal_rows.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/day_result.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

import '../../../../app/open_app.dart';
import '../../example_week.dart';

// A Friday.
final _today = DateTime(2026, 12, 18);

/// The example week with a goal of 1 550 kcal and one full week behind.
Future<void> _open(
  WidgetTester tester, {
  String language = 'az',
  AppRoute route = AppRoute.diary,
  bool hasGoal = true,
}) async {
  tester.view
    ..physicalSize = const Size(360, 780)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final phone = MemoryLocalStore();
  if (hasGoal) {
    const goals = DailyGoals(picked: {.calories: 1550});
    await phone.write(StoreKey.dailyGoals, jsonEncode(GoalRows.of(goals)));
    await phone.write(StoreKey.goalWeeks, '["2026-12-13"]');
  }

  await openApp(
    tester,
    language: language,
    route: route,
    store: phone,
    clock: () => _today,
    mealLogs: ExampleWeek(today: _today),
  );
}

void main() {
  testWidgets('each day shows whether the goal was reached', (tester) async {
    final semantics = tester.ensureSemantics();
    await _open(tester);

    final days = tester.widgetList<WeekDay>(find.byType(WeekDay)).toList();
    // 1 576 kcal on Thursday. Friday is today, with 1 046 kcal so far.
    expect(days[3].result, DayResult.reached);
    expect(days[4].result, isNull);
    expect(days[5].result, isNull);
    expect(
      find.semantics.byLabel('17 dekabr, cümə axşamı, hədəfə çatılıb'),
      findsOne,
    );
    semantics.dispose();
  });

  testWidgets('the marks are explained in words', (tester) async {
    await _open(tester);
    // Today has no mark yet, so the marks of the other days are explained.
    expect(find.text('hədəfə çatılan gün'), findsOneWidget);
    expect(find.text('hədəfdən kənar gün'), findsOneWidget);

    await tester.tap(find.byType(WeekDay).at(3));
    await tester.pumpAndSettle();
    expect(find.text('Hədəfə çatmısan: 1.576 / 1.550 kkal'), findsOneWidget);
    expect(find.text('hədəfə çatılan gün'), findsNothing);

    final results = [
      for (final day in tester.widgetList<WeekDay>(find.byType(WeekDay)))
        day.result,
    ];
    await tester.tap(find.byType(WeekDay).at(results.indexOf(.missed)));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(RegExp('^Hədəfi keçmisən|^Hədəfə çatmamısan')),
      findsOneWidget,
    );
  });

  testWidgets('without own goals there are no results or badge', (
    tester,
  ) async {
    await _open(tester, hasGoal: false);

    final days = tester.widgetList<WeekDay>(find.byType(WeekDay));
    expect(days.any((day) => day.result != null), isFalse);
    expect(find.byType(GoalWeeksBadge), findsNothing);
    expect(find.text('hədəfə çatılan gün'), findsNothing);
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('the badge fits the Diary and Profile in $language', (
      tester,
    ) async {
      await _open(tester, language: language);
      expect(find.byIcon(Icons.emoji_events_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);

      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      tester.platformDispatcher.clearAllTestValues();
      goTo(tester, AppRoute.profile);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.emoji_events_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
