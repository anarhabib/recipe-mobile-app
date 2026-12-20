import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/sync/account_sync.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/sync/sync_remote.dart';
import 'package:mise/features/nutrition/data/body_profile_store.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/profile/data/repositories/account_repository_provider.dart';

import '../fake_account_repository.dart';
import '../fake_sync_remote.dart';

const _annaId = 'anna-id';

/// One container is one start of the app, and a store is one phone.
void main() {
  late FakeSyncRemote server;

  setUp(() => server = FakeSyncRemote());

  ProviderContainer startAsAnna([MemoryLocalStore? store]) {
    return ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(store ?? MemoryLocalStore()),
        accountRepositoryProvider.overrideWithValue(
          FakeAccountRepository(user: anna),
        ),
        syncRemoteProvider.overrideWithValue(server),
      ],
    )..listen(accountSyncProvider, (_, _) {});
  }

  /// Sends at once, instead of waiting two seconds.
  Future<void> send(ProviderContainer app) async {
    await app.read(accountSyncProvider.notifier).onHide();
    await pumpEventQueue();
  }

  test('a goal changed again replaces the one in the account', () async {
    final tablet = MemoryLocalStore();
    final app = startAsAnna();
    await pumpEventQueue();
    app.read(dailyGoalsStoreProvider.notifier).raise(Nutrient.protein);
    await send(app);
    startAsAnna(tablet);
    await pumpEventQueue();

    app.read(dailyGoalsStoreProvider.notifier).raise(Nutrient.protein);
    await send(app);
    final other = startAsAnna(tablet);
    await pumpEventQueue();

    expect(server.rowsOf(_annaId, 'daily_goals'), [
      {'nutrient': 'protein', 'amount': 60},
    ]);
    expect(other.read(dailyGoalsStoreProvider).of(Nutrient.protein), 60);
  });

  test('standard goals again on one phone are standard on the other', () async {
    final tablet = MemoryLocalStore();
    final app = startAsAnna();
    app.read(dailyGoalsStoreProvider.notifier).raise(Nutrient.protein);
    await pumpEventQueue();
    await send(app);
    startAsAnna(tablet);
    await pumpEventQueue();

    app.read(dailyGoalsStoreProvider.notifier).reset();
    await send(app);
    final other = startAsAnna(tablet);
    await pumpEventQueue();

    expect(server.rowsOf(_annaId, 'daily_goals'), isEmpty);
    expect(other.read(dailyGoalsStoreProvider).isStandard, isTrue);
  });

  test('the body never goes to the account', () async {
    final app = startAsAnna();
    await pumpEventQueue();
    app
        .read(bodyProfileStoreProvider.notifier)
        .save(
          const BodyProfile(
            sex: .female,
            age: 30,
            heightCm: 165,
            weightKg: 60,
            activity: .someSport,
            aim: .keep,
          ),
        );
    await send(app);

    expect(server.saved.toString(), isNot(contains('weight')));
    expect(server.changes, 0);
  });
}
