import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/sync/account_sync.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/sync_remote.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/basket/data/basket_store.dart';
import 'package:nush/features/basket/data/own_items.dart';
import 'package:nush/features/basket/domain/entities/basket_entry.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/data/repositories/account_repository_provider.dart';
import 'package:nush/features/profile/domain/entities/account_change.dart';
import 'package:nush/features/profile/domain/entities/signed_in_user.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';

import '../fake_account_repository.dart';
import '../fake_sync_remote.dart';

const _annaId = 'anna-id';
final SignedInUser _ben = anna.copyWith(id: 'ben-id');

final _plov = MealLog(
  date: DateTime(2026, 12, 24),
  slot: MealSlot.dinner,
  dish: const MealDish.recipe('plov'),
);
final _oats = MealLog(
  date: DateTime(2026, 12, 25),
  slot: MealSlot.breakfast,
  dish: const MealDish.own('oats'),
  servings: 1.5,
);

/// One container is one start of the app, and a store is one phone.
void main() {
  late FakeSyncRemote server;
  late MemoryLocalStore phone;
  late FakeAccountRepository accounts;

  setUp(() {
    server = FakeSyncRemote();
    phone = MemoryLocalStore();
    accounts = FakeAccountRepository();
  });

  ProviderContainer start({
    MemoryLocalStore? store,
    FakeAccountRepository? account,
  }) {
    return ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(store ?? phone),
        accountRepositoryProvider.overrideWithValue(account ?? accounts),
        syncRemoteProvider.overrideWithValue(server),
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 20, 13)),
      ],
    )..listen(accountSyncProvider, (_, _) {});
  }

  /// A phone where Anna is signed in.
  ProviderContainer startAsAnna([MemoryLocalStore? store]) {
    return start(
      store: store,
      account: FakeAccountRepository(user: anna),
    );
  }

  /// Sends at once, instead of waiting two seconds.
  Future<void> send(ProviderContainer app) async {
    await app.read(accountSyncProvider.notifier).onHide();
    await pumpEventQueue();
  }

  List<String> favorites(ProviderContainer app) {
    return app.read(favoriteRecipesProvider);
  }

  test('without an account nothing is sent', () async {
    final app = start();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await send(app);

    expect(server.saved, isEmpty);
  });

  test('the first login keeps the phone and adds the account', () async {
    server.rowsOf(_annaId, 'favorites').add({'recipe_id': 'dolma'});
    final app = start();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    accounts.happen(const UserSignedIn(anna));
    await pumpEventQueue();

    expect(favorites(app), unorderedEquals(['plov', 'dolma']));
    expect(server.rowsOf(_annaId, 'favorites'), hasLength(2));
  });

  test('all six lists arrive on another phone', () async {
    final app = startAsAnna();
    await pumpEventQueue();
    const entry = BasketEntry(
      recipeId: 'plov',
      servings: 3,
      ingredientIds: ['rice', 'onion'],
      boughtIds: {'rice'},
    );
    app.read(favoriteRecipesProvider.notifier)
      ..add('plov')
      ..add('dolma');
    app.read(pantryStoreProvider.notifier).toggle('salt');
    app.read(ownItemsProvider.notifier)
      ..add('çörək')
      ..add('süd 1 l');
    await app.read(basketStoreProvider.notifier).add(entry);
    app.read(dailyGoalsStoreProvider.notifier).raise(Nutrient.protein);
    // The same meal twice on one day.
    await app.read(mealLogStoreProvider.notifier).logNow('plov');
    await app.read(mealLogStoreProvider.notifier).logNow('plov');
    await send(app);

    final other = startAsAnna(MemoryLocalStore());
    await pumpEventQueue();

    expect(favorites(other), ['dolma', 'plov']);
    expect(other.read(pantryStoreProvider).keys, {'salt'});
    expect(other.read(ownItemsProvider), app.read(ownItemsProvider));
    expect(other.read(basketStoreProvider).value, [entry]);
    expect(other.read(dailyGoalsStoreProvider).picked, {Nutrient.protein: 55});
    expect(
      other.read(mealLogStoreProvider).value,
      app.read(mealLogStoreProvider).value,
    );
    expect(other.read(mealLogStoreProvider).value, hasLength(2));
  });

  test('the plan made before the first login arrives on another phone, '
      'and a meal taken off it goes there too', () async {
    final tablet = MemoryLocalStore();
    final app = start();
    app.read(mealPlanStoreProvider.notifier).addAll([_plov, _oats, _plov]);
    accounts.happen(const UserSignedIn(anna));
    await pumpEventQueue();

    final other = startAsAnna(tablet);
    await pumpEventQueue();
    expect(other.read(mealPlanStoreProvider), [_plov, _oats, _plov]);
    expect(other.read(mealLogStoreProvider).value, isEmpty);

    app.read(mealPlanStoreProvider.notifier).remove(_oats);
    await send(app);
    final later = startAsAnna(tablet);
    await pumpEventQueue();
    expect(later.read(mealPlanStoreProvider), [_plov, _plov]);
  });

  test('what was removed on one phone goes on the other', () async {
    final tablet = MemoryLocalStore();
    final app = startAsAnna();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await pumpEventQueue();
    await send(app);
    startAsAnna(tablet);
    await pumpEventQueue();

    app.read(favoriteRecipesProvider.notifier).toggle('plov');
    await send(app);
    final other = startAsAnna(tablet);
    await pumpEventQueue();

    expect(favorites(other), isEmpty);
  });

  test('changes made offline are sent at the next start', () async {
    startAsAnna();
    await pumpEventQueue();
    server.failure = const NetworkFailure();
    final offline = startAsAnna();
    offline.read(favoriteRecipesProvider.notifier).add('plov');
    await send(offline);
    expect(server.rowsOf(_annaId, 'favorites'), isEmpty);

    server.failure = null;
    startAsAnna();
    await pumpEventQueue();

    expect(server.rowsOf(_annaId, 'favorites'), hasLength(1));
  });

  test('an unexpected error does not stop later syncs', () async {
    server.error = StateError('broken');
    final app = startAsAnna();
    await pumpEventQueue();

    server.error = null;
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await send(app);

    expect(server.rowsOf(_annaId, 'favorites'), hasLength(1));
  });

  test('a start without changes sends nothing', () async {
    final app = startAsAnna();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await pumpEventQueue();
    await send(app);
    final before = server.changes;

    startAsAnna();
    await pumpEventQueue();

    expect(server.changes, before);
  });

  test("another account does not get the first one's lists", () async {
    final app = start();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    accounts.happen(const UserSignedIn(anna));
    await pumpEventQueue();
    await accounts.logOut();
    await pumpEventQueue();
    expect(favorites(app), ['plov'], reason: 'logging out keeps the list');

    app.read(favoriteRecipesProvider.notifier).add('menemen');
    server.rowsOf(_ben.id, 'favorites').add({'recipe_id': 'dolma'});
    accounts.happen(UserSignedIn(_ben));
    await pumpEventQueue();

    expect(favorites(app), unorderedEquals(['menemen', 'dolma']));
    expect(
      server.rowsOf(_ben.id, 'favorites'),
      isNot(contains(equals({'recipe_id': 'plov'}))),
    );
    expect(server.rowsOf(_annaId, 'favorites'), [
      {'recipe_id': 'plov'},
    ]);
  });

  test('after deleting the account, a new one gets the lists', () async {
    final app = start();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    accounts.happen(const UserSignedIn(anna));
    await pumpEventQueue();
    await app.read(accountStoreProvider.notifier).deleteAccount();
    accounts.happen(UserSignedIn(_ben));
    await pumpEventQueue();

    expect(favorites(app), ['plov']);
    expect(server.rowsOf(_ben.id, 'favorites'), hasLength(1));
  });

  test('an account deleted on another phone empties nothing here', () async {
    final app = startAsAnna();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await pumpEventQueue();
    await send(app);

    server
      ..saved.clear()
      ..deleted.add(_annaId);
    final later = startAsAnna();
    await pumpEventQueue();

    expect(favorites(later), ['plov']);
    expect(phone.read(StoreKey.syncedFavorites), isEmpty);
  });

  test('a damaged list comes back and is not deleted', () async {
    final app = startAsAnna();
    app.read(favoriteRecipesProvider.notifier).add('plov');
    await pumpEventQueue();
    await send(app);

    await phone.write(StoreKey.favorites, '{not json');
    final later = startAsAnna();
    await pumpEventQueue();

    expect(favorites(later), ['plov']);
    expect(server.rowsOf(_annaId, 'favorites'), hasLength(1));
  });

  test('a row from a newer app is left alone', () async {
    final row = {
      'name': 'Un',
      'amount': 2,
      'unit': 'barrel',
      'is_bought': false,
    };
    server.rowsOf(_annaId, 'basket_own_items').add(row);
    final app = startAsAnna();
    await pumpEventQueue();
    app.read(ownItemsProvider.notifier).add('duz');
    await send(app);

    expect(app.read(ownItemsProvider), hasLength(1));
    expect(server.rowsOf(_annaId, 'basket_own_items'), contains(row));
  });
}
