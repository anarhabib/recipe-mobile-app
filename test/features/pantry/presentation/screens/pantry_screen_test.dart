import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/pantry/presentation/screens/pantry_screen.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_chip.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_error.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_loading.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';

import '../../../../app/open_app.dart';
import '../../../profile/presentation/profile_test_helpers.dart';
import '../../../recipes/presentation/screens/discover_test_repositories.dart';

void main() {
  // The tab bar's hidden search field is in the tree too.
  final searchField = find.descendant(
    of: find.byType(PantryScreen),
    matching: find.byType(TextField),
  );

  Finder chip(String name) => find.widgetWithText(PantryChip, name);

  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language, also with large text', (tester) async {
        setScreen(tester, size);
        await openApp(tester, language: language, route: AppRoute.pantry);
        expect(find.byType(PantryChip), findsNWidgets(53));
        expect(tester.takeException(), isNull);

        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('a tapped ingredient is at home, saved and counted', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    setScreen(tester, phoneSizes.first);
    await openApp(tester, route: AppRoute.profile, store: phone);
    await tester.tap(find.text('Evdə olanlar'));
    await tester.pumpAndSettle();

    final avocado = chip('Avokado');
    await tester.tap(avocado);
    await tester.pumpAndSettle();
    expect(phone.read(StoreKey.pantry), '["avocado"]');
    expect(
      tester.getSemantics(avocado),
      isSemantics(
        label: 'Avokado',
        isButton: true,
        isToggled: true,
        hasToggledState: true,
        hasTapAction: true,
      ),
    );

    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.text('1 məhsul'), findsOneWidget);
  });

  testWidgets('search narrows the list, and X brings it back', (tester) async {
    await openApp(tester, route: AppRoute.pantry);

    await tester.enterText(searchField, 'sogan');
    await tester.pumpAndSettle();
    expect(find.byType(PantryChip), findsNWidgets(2));
    expect(chip('Soğan'), findsOneWidget);
    expect(chip('Yaşıl soğan'), findsOneWidget);

    await tester.enterText(searchField, 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Belə məhsul tapılmadı.'), findsOneWidget);

    await tester.tap(control('Axtarışı təmizlə'));
    await tester.pumpAndSettle();
    expect(find.byType(PantryChip), findsNWidgets(53));
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    await openApp(tester, route: AppRoute.pantry);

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
    expect(find.byType(PantryChip), findsNWidgets(53));
  });

  testWidgets('shows a quiet shape while loading', (tester) async {
    await openApp(tester, route: AppRoute.pantry, recipes: SlowRepository());

    expect(find.byType(PantryLoading), findsOneWidget);
  });
}
