import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/flags/current_plan.dart';
import 'package:nush/core/flags/user_plan.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/data/repositories/account_repository_provider.dart';
import 'package:nush/features/profile/domain/entities/account_change.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../app/fake_account_repository.dart';

const _annaPlus = UserProfile(
  id: 'anna-id',
  handle: 'anna',
  plan: UserPlan.plus,
);

/// One container is one start of the app, and the shared store is the phone.
void main() {
  late MemoryLocalStore phone;

  setUp(() => phone = MemoryLocalStore());

  ProviderContainer startApp(FakeAccountRepository server) {
    final container = ProviderContainer.test(
      overrides: [
        localStoreProvider.overrideWithValue(phone),
        accountRepositoryProvider.overrideWithValue(server),
      ],
    );

    return container..read(accountStoreProvider);
  }

  AccountState account(ProviderContainer app) => app.read(accountStoreProvider);

  test('without an account the plan is free', () {
    final app = startApp(FakeAccountRepository());

    expect(account(app), const AccountState());
    expect(app.read(currentPlanProvider), UserPlan.free);
  });

  test('signing in loads the name and the plan', () async {
    final server = FakeAccountRepository(profile: _annaPlus);
    final app = startApp(server);

    server.happen(const UserSignedIn(anna));
    await pumpEventQueue();

    expect(account(app).handle, 'anna');
    expect(account(app).isLoading, isFalse);
    expect(app.read(currentPlanProvider), UserPlan.plus);
  });

  test('the profile is there at the next start, also offline', () async {
    startApp(FakeAccountRepository(user: anna, profile: _annaPlus));
    await pumpEventQueue();

    final offline = FakeAccountRepository(user: anna)
      ..failure = const NetworkFailure();
    final app = startApp(offline);
    expect(account(app).handle, 'anna');

    await pumpEventQueue();
    expect(account(app).handle, 'anna');
    expect(app.read(currentPlanProvider), UserPlan.plus);
  });

  test('a saved profile never shows in another account', () async {
    startApp(FakeAccountRepository(user: anna, profile: _annaPlus));
    await pumpEventQueue();

    final other = FakeAccountRepository(user: anna.copyWith(id: 'other-id'))
      ..failure = const NetworkFailure();
    final app = startApp(other);

    expect(account(app).profile, isNull);
    expect(app.read(currentPlanProvider), UserPlan.free);
  });

  test('signing out forgets the profile', () async {
    final server = FakeAccountRepository(user: anna, profile: _annaPlus);
    final app = startApp(server);
    await pumpEventQueue();

    await server.logOut();
    await pumpEventQueue();

    expect(account(app), const AccountState());
    expect(phone.read(StoreKey.userProfile), isEmpty);
  });

  test('a plan this app does not know is free', () {
    final profile = UserProfile.fromJson(const {
      'id': 'anna-id',
      'handle': 'anna',
      'plan': 'gold',
    });

    expect(profile.plan, UserPlan.free);
  });

  test('a damaged saved profile counts as none', () async {
    await phone.write(StoreKey.userProfile, '{not json');
    final app = startApp(FakeAccountRepository(user: anna));

    expect(account(app).profile, isNull);
  });
}
