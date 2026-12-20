import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/nav_bar.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';
import 'package:mise/features/profile/presentation/screens/photo_credits_screen.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';
import 'package:mise/features/profile/presentation/widgets/photo_credits_link.dart';

import '../../../../app/fake_account_repository.dart';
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
        // The small link ends above the tab bar, not behind it.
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

  testWidgets('the photo credits open, and Back returns', (tester) async {
    await openApp(tester, route: AppRoute.profile);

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
