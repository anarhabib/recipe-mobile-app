import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/nutrition/presentation/screens/body_screen.dart';
import 'package:nush/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:nush/features/recipes/presentation/screens/discover_screen.dart';

import 'open_app.dart';

/// What the app remembers: one container is one run of the app, and the
/// shared store is the phone.
void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  ProviderContainer startApp() {
    return ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone),
        deviceLocalesProvider.overrideWithValue(const [Locale('en', 'US')]),
      ],
    );
  }

  test('the language is remembered', () {
    startApp().read(appLocaleProvider.notifier).choose(AppLanguage.ru);

    expect(startApp().read(appLocaleProvider).languageCode, 'ru');
  });

  test('an unknown saved language follows the phone', () async {
    await phone.write(StoreKey.language, 'xx');

    expect(startApp().read(appLocaleProvider).languageCode, 'en');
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
