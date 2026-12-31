import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/presentation/widgets/week_menu_day.dart';
import 'package:nush/features/nutrition/presentation/widgets/week_menu_row.dart';
import 'package:nush/features/pantry/presentation/screens/pantry_screen.dart';

import '../../../../app/open_app.dart';

// A Wednesday.
final _today = DateTime(2026, 12, 23);

Future<void> _openDiary(
  WidgetTester tester, {
  MemoryLocalStore? phone,
  Set<Feature> features = const {Feature.weekMenu},
}) {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  return openApp(
    tester,
    language: 'az',
    route: AppRoute.diary,
    clock: () => _today,
    store: phone ?? MemoryLocalStore(),
    features: features,
  );
}

Future<void> _tap(WidgetTester tester, Finder button) async {
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _makeMenu(WidgetTester tester) async {
  await _tap(tester, find.text('Menyu qur'));
  await _tap(tester, find.text('Menyunu qur'));
}

List<Object?> _savedList(MemoryLocalStore phone, StoreKey key) {
  return jsonDecode(phone.read(key) ?? '[]') as List<Object?>;
}

/// The toast hides by itself; its timer must end before the test does.
Future<void> _waitForToast(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('without the feature the Diary has no week menu', (tester) async {
    await _openDiary(tester, features: const {});

    expect(find.text('Həftəlik menyu'), findsNothing);
  });

  testWidgets('a menu goes into the plan and the basket', (tester) async {
    final phone = MemoryLocalStore();
    await _openDiary(tester, phone: phone);
    await _makeMenu(tester);

    expect(find.byType(WeekMenuDay), findsNWidgets(7));
    expect(find.byType(WeekMenuRow), findsNWidgets(21));

    await _tap(tester, find.text('Plana və səbətə əlavə et'));

    expect(_savedList(phone, StoreKey.mealPlan), hasLength(21));
    expect(_savedList(phone, StoreKey.basket), isNotEmpty);
    expect(find.byType(AppToast), findsOneWidget);
    // The week is full, so the card is gone.
    expect(find.text('Menyu qur'), findsNothing);
    await _waitForToast(tester);
  });

  testWidgets('only the plan leaves the basket empty', (tester) async {
    final phone = MemoryLocalStore();
    await _openDiary(tester, phone: phone);
    await _makeMenu(tester);
    await _tap(tester, find.text('Yalnız plana əlavə et'));

    expect(_savedList(phone, StoreKey.mealPlan), hasLength(21));
    expect(_savedList(phone, StoreKey.basket), isEmpty);
    await _waitForToast(tester);
  });

  testWidgets('a swap brings another dish, and planned meals stay', (
    tester,
  ) async {
    final soup = MealLog(
      date: DateTime(2026, 12, 24),
      slot: MealSlot.lunch,
      dish: const MealDish.recipe('red-lentil-soup'),
    );
    final plan = jsonEncode([MealLogDto.fromEntity(soup)]);
    await _openDiary(
      tester,
      phone: MemoryLocalStore({StoreKey.mealPlan: plan}),
    );
    await _makeMenu(tester);

    MealLog logAt(int index) {
      final row = tester.widget<WeekMenuRow>(
        find.byType(WeekMenuRow).at(index),
      );

      return row.row.meal.log;
    }

    expect(logAt(1), soup);
    // The planned soup can't be swapped, so 20 meals can.
    expect(find.byIcon(Icons.sync_rounded), findsNWidgets(20));

    final breakfast = logAt(0);
    await _tap(tester, find.byIcon(Icons.sync_rounded).first);

    expect(logAt(0).dish, isNot(breakfast.dish));
    expect(logAt(1), soup);
  });

  testWidgets('the choices stay for the next menu', (tester) async {
    final phone = MemoryLocalStore();
    await _openDiary(tester, phone: phone);
    await _tap(tester, find.text('Menyu qur'));
    await _tap(tester, find.text('Vegetarian'));
    await _tap(tester, find.text('Bir dəfə bişir, iki gün ye'));
    await _tap(tester, find.text('Yeməklər təkrarlanmasın'));

    expect(jsonDecode(phone.read(StoreKey.menuChoices) ?? ''), {
      'diet': 'vegetarian',
      'cooks_ahead': false,
      'uses_pantry': false,
      'avoids_repeats': true,
    });
  });

  testWidgets('a menu from what is at home says what is missing', (
    tester,
  ) async {
    final phone = MemoryLocalStore({StoreKey.pantry: '["egg","onion"]'});
    await _openDiary(tester, phone: phone);
    await _tap(tester, find.text('Menyu qur'));
    await _tap(tester, find.text('Evdəkilərdən qur'));
    await _tap(tester, find.text('Menyunu qur'));

    // 7 breakfasts, 1 lunch and 7 dinners are cooked; 6 lunches are ready.
    expect(find.textContaining('məhsul çatmır'), findsNWidgets(15));
  });

  testWidgets('with nothing at home the switch opens that list', (
    tester,
  ) async {
    await _openDiary(tester);
    await _tap(tester, find.text('Menyu qur'));
    await _tap(tester, find.text('Evdəkilərdən qur'));

    expect(find.byType(PantryScreen), findsOneWidget);
  });
}
