import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/account_steps.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/profile/domain/entities/account_state.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';

import '../fake_account_repository.dart';

void main() {
  const signedOut = AccountState();
  const loading = AccountState(user: anna, isLoading: true);
  const nameless = AccountState(
    user: anna,
    profile: UserProfile(id: 'a'),
  );
  const named = AccountState(
    user: anna,
    profile: UserProfile(id: 'a', handle: 'anna'),
  );

  test('a finished account never moves the user', () {
    expect(accountSteps(signedOut, loading), isNull);
    expect(accountSteps(loading, named), isNull);
    expect(accountSteps(named, signedOut), isNull);
  });

  test('a missing name is asked for once', () {
    expect(accountSteps(loading, nameless), [AppRoute.pickHandle]);
    expect(accountSteps(nameless, nameless.copyWith(isLoading: true)), isNull);
  });

  test('a new password comes first, then the missing name', () {
    final forgot = nameless.copyWith(needsNewPassword: true);

    expect(accountSteps(signedOut, forgot), [AppRoute.newPassword]);
    expect(accountSteps(forgot, nameless), [AppRoute.pickHandle]);
    expect(
      accountSteps(named.copyWith(needsNewPassword: true), named),
      isEmpty,
    );
  });

  test('an old link opens the sign-in page', () {
    const expired = AccountState(hasExpiredLink: true);

    expect(accountSteps(signedOut, expired), [AppRoute.signIn]);
    expect(accountSteps(expired, signedOut), isNull);
  });
}
