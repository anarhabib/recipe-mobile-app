import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/rolling_number.dart';
import 'package:mise/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/meal_log.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

import '../../../../app/open_app.dart';
import '../../example_week.dart';

// A Friday.
final _today = DateTime(2026, 12, 18);
final _saturday = DateTime(2026, 12, 19);

MemoryLocalStore _phoneWith(List<MealLog> plans) {
  final dtos = [for (final plan in plans) MealLogDto.fromEntity(plan)];

  return MemoryLocalStore({StoreKey.mealPlan: jsonEncode(dtos)});
}

Future<void> _openDiary(WidgetTester tester, MemoryLocalStore phone) {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  return openApp(
    tester,
    language: 'az',
    route: AppRoute.diary,
    clock: () => _today,
    mealLogs: ExampleWeek(today: _today),
    store: phone,
  );
}

Future<void> _pickDay(WidgetTester tester, int index) async {
  await tester.tap(find.byType(WeekDay).at(index));
  await tester.pumpAndSettle();
}

/// The page ends under the floating tab bar, so the last row is lifted
/// above it.
Future<void> _scrollAboveNav(WidgetTester tester) async {
  await tester.drag(find.byType(SingleChildScrollView).first, _scrollUp);
  await tester.pumpAndSettle();
}

const _scrollUp = Offset(0, -400);

void main() {
  final soup = MealLog(
    date: _saturday,
    slot: MealSlot.lunch,
    dish: const MealDish.recipe('red-lentil-soup'),
  );

  testWidgets('a coming day shows its plan in place of the rings', (
    tester,
  ) async {
    await _openDiary(tester, _phoneWith([soup]));
    await _pickDay(tester, 5);

    expect(find.text('Günün planı'), findsOneWidget);
    expect(find.text('1 yemək'), findsOneWidget);
    expect(find.text('Nahar · Plan'), findsOneWidget);
    expect(find.text('Plana'), findsOneWidget);
    // 363.8 kcal a serving, added up from the seed outside the app.
    final total = tester.widget<RollingNumber>(find.byType(RollingNumber));
    expect(total.value, closeTo(364, 1));
  });

  testWidgets('a coming day with no plan says how to add one', (tester) async {
    await _openDiary(tester, MemoryLocalStore());
    await _pickDay(tester, 6);

    expect(
      find.text('Hələ plan yoxdur. "Plana" ilə yemək əlavə et.'),
      findsOne,
    );
    expect(find.text('0 yemək'), findsOneWidget);
  });

  testWidgets("Ate it moves today's plan into the diary", (tester) async {
    final phone = _phoneWith([soup.copyWith(date: _today)]);
    await _openDiary(tester, phone);
    expect(find.byType(MealRow), findsNWidgets(4));

    await _scrollAboveNav(tester);
    await tester.tap(find.text('Yedim'));
    await tester.pumpAndSettle();

    expect(find.text('Yedim'), findsNothing);
    expect(find.byType(MealRow), findsNWidgets(4));
    expect(find.text('4 qeyd'), findsOneWidget);
    expect(phone.read(StoreKey.mealPlan), '[]');
  });

  testWidgets('the arrows go between weeks and stop at the limit', (
    tester,
  ) async {
    await _openDiary(tester, MemoryLocalStore());
    await tester.tap(find.bySemanticsLabel('Növbəti həftə'));
    await tester.pumpAndSettle();
    expect(find.text('21 dek – 27 dek'), findsOneWidget);

    for (var week = 0; week < 3; week++) {
      await tester.tap(find.bySemanticsLabel('Növbəti həftə'));
      await tester.pumpAndSettle();
    }
    // Four weeks ahead is as far as it goes.
    await tester.tap(find.bySemanticsLabel('Növbəti həftə'));
    await tester.pumpAndSettle();
    expect(find.text('11 yan – 17 yan'), findsOneWidget);
  });

  testWidgets('a recipe is planned on the day picked in the diary', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    await _openDiary(tester, phone);
    await _pickDay(tester, 5);
    await tester.tap(find.text('Plana'));
    await tester.pumpAndSettle();
    expect(find.text('Şənbə üçün plan'), findsOneWidget);

    await tester.tap(find.text('Reseptlərdən'));
    await tester.pumpAndSettle();
    final router = ProviderScope.containerOf(tester.element(find.byType(App)))
        .read(appRouterProvider);
    unawaited(router.push('/recipe/kuku-herbs'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Plana əlavə et'));
    await tester.tap(find.text('Plana əlavə et'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nahar'));
    await tester.tap(find.text('Plana əlavə et').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final toast = tester.widget<AppToast>(find.byType(AppToast));
    expect(toast.title, 'Plana əlavə olundu');
    expect(toast.message, 'Şənbə, Nahar');
    expect(phone.read(StoreKey.mealPlan), contains('2026-12-19'));

    // The toast hides by itself.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
