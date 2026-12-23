import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/at_home_chip.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_error.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_loading.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_row.dart';
import 'package:nush/features/profile/presentation/screens/profile_screen.dart';

import '../../../../app/open_app.dart';
import '../../../profile/presentation/profile_test_helpers.dart';
import '../../../recipes/presentation/screens/discover_test_repositories.dart';

void main() {
  Finder chip(String name) => find.widgetWithText(AtHomeChip, name);

  Future<void> openSheet(WidgetTester tester) async {
    await tester.tap(find.text('Əlavə et'));
    await tester.pumpAndSettle();
  }

  MemoryLocalStore phoneWith(String pantry) {
    final phone = MemoryLocalStore();
    unawaited(phone.write(StoreKey.pantry, pantry));

    return phone;
  }

  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language, also with large text', (tester) async {
        setScreen(tester, size);
        await openApp(
          tester,
          language: language,
          route: AppRoute.pantry,
          store: phoneWith(
            '["avocado", {"ingredient_id": "eggs", "is_low": true, '
            '"added_at": "2020-01-01T00:00:00Z"}]',
          ),
        );
        expect(find.byType(PantryRow), findsNWidgets(2));
        expect(tester.takeException(), isNull);

        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('an added ingredient is at home, saved and counted', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.profile, store: phone);
    await tester.tap(find.text('Evdə olanlar'));
    await tester.pumpAndSettle();
    await openSheet(tester);

    await tester.tap(chip('Yumurta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1 məhsul əlavə et'));
    await tester.pumpAndSettle();

    expect(phone.read(StoreKey.pantry), contains('eggs'));
    expect(find.byType(PantryRow), findsOneWidget);
    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.text('1 məhsul'), findsOneWidget);
  });

  testWidgets('running low goes to the shopping list, and back', (
    tester,
  ) async {
    final phone = phoneWith('["eggs"]');
    await openApp(tester, route: AppRoute.pantry, store: phone);

    await tester.tap(find.text('Var'));
    await tester.pumpAndSettle();
    expect(find.text('Az qalıb'), findsOneWidget);
    expect(phone.read(StoreKey.ownItems), contains('Yumurta'));

    await tester.tap(find.text('Az qalıb'));
    await tester.pumpAndSettle();
    expect(phone.read(StoreKey.ownItems), '[]');
  });

  testWidgets('the level keeps to the right edge while it changes', (
    tester,
  ) async {
    await openApp(tester, route: AppRoute.pantry, store: phoneWith('["eggs"]'));
    // The app opens with animations off; this test is about one.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    await tester.pumpAndSettle();
    final edge = tester.getTopRight(find.text('Var')).dx;

    await tester.tap(find.text('Var'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Az qalıb'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));

    expect(tester.getTopRight(find.text('Var')).dx, moreOrLessEquals(edge));
    await tester.pumpAndSettle();
  });

  testWidgets('adding with the keyboard open keeps the Basket switch', (
    tester,
  ) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.basket);
    await tester.tap(find.text('Evdə'));
    await tester.pumpAndSettle();
    await openSheet(tester);

    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();
    await tester.tap(chip('Yumurta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1 məhsul əlavə et'));
    await tester.pumpAndSettle();
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Alınacaqlar'));
    await tester.pumpAndSettle();
    expect(find.byType(PantryRow), findsNothing);
  });

  testWidgets('search finds what to add', (tester) async {
    await openApp(tester, route: AppRoute.pantry);
    await openSheet(tester);

    await tester.enterText(find.byType(TextField).last, 'sogan');
    await tester.pumpAndSettle();
    expect(find.byType(AtHomeChip), findsNWidgets(2));
    expect(chip('Yaşıl soğan'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Belə məhsul tapılmadı.'), findsOneWidget);
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    await openApp(tester, route: AppRoute.pantry, store: phoneWith('["eggs"]'));

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('shows an error, and Retry loads the list', (tester) async {
    final recipes = FlakyRepository();
    await openApp(tester, route: AppRoute.pantry, recipes: recipes);
    expect(find.byType(PantryError), findsOneWidget);

    recipes.failing = false;
    await tester.tap(find.text('Yenidən cəhd et'));
    await tester.pumpAndSettle();
    expect(find.byType(PantryError), findsNothing);
  });

  testWidgets('shows a quiet shape while loading', (tester) async {
    await openApp(tester, route: AppRoute.pantry, recipes: SlowRepository());

    expect(find.byType(PantryLoading), findsOneWidget);
  });
}
