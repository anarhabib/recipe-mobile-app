import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/nav_bar.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';
import 'package:nush/features/profile/presentation/screens/photo_credits_screen.dart';
import 'package:nush/features/profile/presentation/screens/profile_screen.dart';
import 'package:nush/features/profile/presentation/widgets/account_row.dart';
import 'package:nush/features/profile/presentation/widgets/photo_credits_link.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';

import '../../../../app/fake_account_repository.dart';
import '../../../../app/fake_photo.dart';
import '../../../../app/open_app.dart';
import '../profile_test_helpers.dart';

void main() {
  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language', (tester) async {
        setScreen(tester, size);

        await openApp(tester, language: language, route: AppRoute.profile);

        expect(tester.takeException(), isNull);
        // At the end of the page, the small link is above the tab bar.
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
        await tester.pumpAndSettle();
        expect(
          tester.getRect(find.byType(PhotoCreditsLink)).bottom,
          lessThanOrEqualTo(tester.getRect(find.byType(NavBar)).top),
        );
      });
    }
  }

  testWidgets('picking a language changes the app and is saved', (
    tester,
  ) async {
    final phone = MemoryLocalStore();
    await openApp(tester, route: AppRoute.profile, store: phone);
    expect(find.text('Dil'), findsOneWidget);

    await tester.tap(control('Русский'));
    await tester.pumpAndSettle();

    expect(find.text('Язык'), findsOneWidget);
    expect(phone.read(StoreKey.language), 'ru');
    expect(
      tester.getSemantics(control('Русский')),
      isSemantics(isButton: true, isSelected: true, hasTapAction: true),
    );
    expect(
      tester.getSemantics(control('Azərbaycanca')),
      isSemantics(isButton: true, isSelected: false, hasTapAction: true),
    );
  });

  testWidgets('only healthy dishes are offered after switching it on', (
    tester,
  ) async {
    setScreen(tester, phoneSizes.first);
    final phone = MemoryLocalStore();
    await openApp(tester, route: AppRoute.profile, store: phone);

    await tester.tap(find.text('Yalnız sağlam yeməklər'));
    await tester.pumpAndSettle();
    expect(phone.read(StoreKey.healthyOnly), 'true');

    goTo(tester, AppRoute.discover);
    await tester.pumpAndSettle();
    // The salmon bowl is salty, but a little too much is fine.
    final cards = tester.widgetList<RecipePhotoCard>(
      find.byType(RecipePhotoCard),
    );
    expect(
      {for (final card in cards) card.recipe.id},
      {'salmon-poke-bowl', 'black-bean-bowl'},
    );
  });

  testWidgets('a signed-in user sees their photo and name', (tester) async {
    setScreen(tester, phoneSizes.first);
    await openApp(
      tester,
      route: AppRoute.profile,
      accounts: FakeAccountRepository(
        user: anna.copyWith(
          fullName: 'Anna Maria Smith',
          photoUrl: 'https://photos.example/anna',
        ),
        profile: UserProfile(id: anna.id, handle: 'anna'),
      ),
    );

    const photo = FakePhoto('https://photos.example/anna', .card);
    expect(
      find.byWidgetPredicate((it) => it is Image && it.image == photo),
      findsOneWidget,
    );
    expect(find.text('Anna Maria Smith'), findsOneWidget);
    expect(find.text('@anna'), findsOneWidget);
    // No title and no row: the user is the heading.
    expect(find.text('Profil'), findsNothing);
    expect(find.byType(AccountRow), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('anna@example.com'), findsOneWidget);
  });

  testWidgets('a missing name is still asked for', (tester) async {
    await openApp(
      tester,
      route: AppRoute.profile,
      accounts: FakeAccountRepository(user: anna),
    );

    expect(find.text('Ad seç'), findsOneWidget);
  });

  testWidgets('the photo credits open, and Back returns', (tester) async {
    await openApp(tester, route: AppRoute.profile);

    await tester.ensureVisible(find.text('Foto müəllifləri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Foto müəllifləri'));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoCreditsScreen), findsOneWidget);

    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoCreditsScreen), findsNothing);
    expect(find.byType(ProfileScreen), findsOneWidget);
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    await openApp(tester, route: AppRoute.profile);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('fits very large text', (tester) async {
    setScreen(tester, phoneSizes.last);
    await openApp(
      tester,
      language: 'ru',
      route: AppRoute.profile,
      accounts: FakeAccountRepository(
        user: anna,
        // As long as a name can be.
        profile: UserProfile(id: anna.id, handle: 'm' * 20),
      ),
    );

    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
