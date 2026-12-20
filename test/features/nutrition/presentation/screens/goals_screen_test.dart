import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/presentation/screens/body_screen.dart';
import 'package:mise/features/nutrition/presentation/screens/goals_screen.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';

import '../../../../app/open_app.dart';
import '../../../profile/presentation/profile_test_helpers.dart';

void main() {
  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language', (tester) async {
        setScreen(tester, size);

        await openApp(tester, language: language, route: AppRoute.goals);

        expect(tester.takeException(), isNull);
        expect(find.byType(GoalsScreen), findsOneWidget);
      });
    }
  }

  testWidgets('opens from Profile, and Back returns', (tester) async {
    await openApp(tester, route: AppRoute.profile);

    await tester.tap(find.text('Gündəlik hədəflər'));
    await tester.pumpAndSettle();
    expect(find.byType(GoalsScreen), findsOneWidget);

    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileScreen), findsOneWidget);
  });

  testWidgets('plus and minus change a goal, and reset brings it back', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    await openApp(tester, route: AppRoute.goals, store: phone);
    expect(find.text('2.000'), findsOneWidget);
    expect(find.text('Standart hədəflərə qayıt'), findsNothing);

    await tester.tap(control('Kalori: artır'));
    await tester.pumpAndSettle();
    expect(find.text('2.050'), findsOneWidget);
    expect(phone.read(StoreKey.dailyGoals), contains('2050'));

    expect(find.text('Hədəf bildirişləri'), findsOneWidget);

    final reset = find.text('Standart hədəflərə qayıt');
    await tester.scrollUntilVisible(reset, 200);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    expect(find.text('2.000'), findsOneWidget);
    expect(reset, findsNothing);
  });

  testWidgets('the button opens the questions, and Back returns', (
    tester,
  ) async {
    await openApp(tester, route: AppRoute.goals);

    await tester.tap(find.text('Mənə uyğun hesabla'));
    await tester.pumpAndSettle();
    expect(find.byType(BodyScreen), findsOneWidget);

    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();
    expect(find.byType(GoalsScreen), findsOneWidget);
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    await openApp(tester, route: AppRoute.goals);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('fits very large text', (tester) async {
    setScreen(tester, phoneSizes.last);
    await openApp(tester, language: 'ru', route: AppRoute.goals);

    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
