import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_language.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/basket/data/basket_store.dart';
import 'package:mise/features/basket/data/notify_me.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/nutrition/presentation/screens/body_screen.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import 'open_app.dart';

/// What the app remembers: one container is one run of the app, and the
/// shared store is the phone.
void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  ProviderContainer startApp() {
    return ProviderContainer.test(
      overrides: [localStoreProvider.overrideWithValue(phone)],
    );
  }

  test('the language is remembered', () {
    startApp().read(appLocaleProvider.notifier).choose(AppLanguage.ru);

    expect(startApp().read(appLocaleProvider).languageCode, 'ru');
  });

  test('an unknown saved language falls back to Azerbaijani', () async {
    await phone.write(StoreKey.language, 'xx');

    expect(startApp().read(appLocaleProvider).languageCode, 'az');
  });

  test('the Wolt switch is remembered, on and off', () {
    startApp().read(notifyMeProvider.notifier).toggle();
    expect(startApp().read(notifyMeProvider), isTrue);

    startApp().read(notifyMeProvider.notifier).toggle();
    expect(startApp().read(notifyMeProvider), isFalse);
  });

  test('the basket and its ticks are remembered', () async {
    const entry = BasketEntry(
      recipeId: 'plov',
      servings: 4,
      ingredientIds: ['rice', 'onion'],
    );
    final store = startApp().read(basketStoreProvider.notifier);
    await store.add(entry);
    store.setBought('rice', isBought: true);

    final saved = await startApp().read(basketStoreProvider.future);

    expect(saved, [
      entry.copyWith(boughtIds: {'rice'}),
    ]);
  });

  testWidgets('Welcome shows only until it is finished', (tester) async {
    await openApp(tester, store: phone);
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await tester.tap(find.text('Keç'));
    await tester.pumpAndSettle();
    expect(find.byType(BodyScreen), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await openApp(tester, store: phone);
    expect(find.byType(WelcomeScreen), findsNothing);
    expect(find.byType(DiscoverScreen), findsOneWidget);
  });
}
