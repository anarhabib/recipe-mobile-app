import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/presentation/screens/body_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/goals_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../../../../app/fake_goal_notifier.dart';
import '../../../../app/open_app.dart';
import '../../../profile/presentation/profile_test_helpers.dart';

// Tall enough to show the whole page, so nothing has to be scrolled.
const _tall = Size(390, 1800);

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

Future<void> _type(WidgetTester tester, List<String> numbers) async {
  for (final (index, number) in numbers.indexed) {
    await tester.enterText(find.byType(TextField).at(index), number);
  }
  await tester.pumpAndSettle();
}

Future<void> _answer(WidgetTester tester, {String weight = '80'}) async {
  await _tap(tester, 'Kişi');
  await _type(tester, ['30', '180', weight]);
  await _tap(tester, 'Həftədə 5–7 dəfə');
}

void main() {
  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language', (tester) async {
        setScreen(tester, size);

        await openApp(tester, language: language, route: AppRoute.body);

        expect(tester.takeException(), isNull);
        expect(find.byType(BodyScreen), findsOneWidget);
      });
    }
  }

  testWidgets('the goals change with the answers and are saved', (
    tester,
  ) async {
    setScreen(tester, _tall);
    final phone = MemoryLocalStore();
    final notices = FakeGoalNotifier();
    await openApp(
      tester,
      route: AppRoute.goals,
      store: phone,
      goalNotifier: notices,
    );
    await _tap(tester, 'Mənə uyğun hesabla');

    await _answer(tester);
    expect(find.text('≈ 3.100 kkal gündə'), findsOneWidget);

    await _tap(tester, 'Arıqlamaq');
    expect(find.text('≈ 2.600 kkal gündə'), findsOneWidget);

    await _tap(tester, 'Hədəflərimi qur');
    expect(find.byType(GoalsScreen), findsOneWidget);
    expect(find.text('2.600'), findsOneWidget);
    expect(phone.read(StoreKey.bodyProfile), contains('lose'));
    expect(notices.asked, 1);
    expect(notices.planned, isNotEmpty);
  });

  testWidgets('a weight may have a comma', (tester) async {
    setScreen(tester, _tall);
    final phone = MemoryLocalStore();
    await openApp(tester, route: AppRoute.body, store: phone);

    await _answer(tester, weight: '80,5');
    await _tap(tester, 'Hədəflərimi qur');

    expect(phone.read(StoreKey.bodyProfile), contains('80.5'));
  });

  testWidgets('missing and impossible answers save nothing', (tester) async {
    setScreen(tester, _tall);
    final phone = MemoryLocalStore();
    await openApp(tester, route: AppRoute.body, store: phone);
    final problem = find.textContaining('Bütün sualları cavabla');
    expect(problem, findsNothing);

    await _tap(tester, 'Hədəflərimi qur');
    expect(problem, findsOneWidget);

    await _answer(tester, weight: '8');
    expect(problem, findsOneWidget);
    await _tap(tester, 'Hədəflərimi qur');
    expect(find.byType(BodyScreen), findsOneWidget);
    expect(phone.read(StoreKey.bodyProfile), isNull);
    expect(phone.read(StoreKey.dailyGoals), isNull);

    await _type(tester, ['30', '180', '80']);
    expect(problem, findsNothing);
  });

  testWidgets('someone underweight is told why there is no deficit', (
    tester,
  ) async {
    setScreen(tester, _tall);
    await openApp(tester, route: AppRoute.body);

    await _answer(tester, weight: '55');
    expect(find.textContaining('defisit təklif etmirik'), findsNothing);
    await _tap(tester, 'Arıqlamaq');

    expect(find.textContaining('defisit təklif etmirik'), findsOneWidget);
  });

  testWidgets('after Welcome, the answers lead to Discover', (tester) async {
    setScreen(tester, _tall);
    await openApp(tester);
    await _tap(tester, 'Keç');
    expect(find.text('Yalnız sağlam yeməklər'), findsOneWidget);

    await _answer(tester);
    await _tap(tester, 'Hədəflərimi qur');

    expect(find.byType(DiscoverScreen), findsOneWidget);
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    setScreen(tester, _tall);
    await openApp(tester, route: AppRoute.body);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('fits very large text', (tester) async {
    setScreen(tester, const Size(360, 3000));
    await openApp(tester, language: 'ru', route: AppRoute.body);

    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
