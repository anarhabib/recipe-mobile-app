import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/sync/synced_copy.dart';
import 'package:nush/features/profile/data/repositories/account_repository_provider.dart';
import 'package:nush/features/profile/domain/entities/account_change.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';
import 'package:nush/features/profile/domain/entities/signed_in_user.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_store.g.dart';

/// The app's one answer to "who is signed in".
///
/// The profile is saved on the phone, so the name and the plan are there at
/// once and without internet. It is asked for again at every start.
@Riverpod(keepAlive: true)
class AccountStore extends _$AccountStore {
  static final _log = Logger('AccountStore');

  @override
  AccountState build() {
    final repository = ref.watch(accountRepositoryProvider);
    final changes = repository.changes.listen(_onChange);
    ref.onDispose(changes.cancel);

    final user = repository.user;
    if (user == null) return const AccountState();

    // After this method, because [refresh] changes the state.
    unawaited(Future.microtask(refresh));

    return AccountState(
      user: user,
      profile: _readSaved(user.id),
      isLoading: true,
    );
  }

  /// Asks the server for the profile. Without internet the saved one stays.
  Future<void> refresh() async {
    final user = state.user;
    if (user == null) return;

    state = state.copyWith(isLoading: true);
    final result = await ref.read(accountRepositoryProvider).loadProfile();
    // Somebody signed out, or in, while the server was answering.
    if (!ref.mounted || state.user?.id != user.id) return;

    switch (result) {
      case Ok(:final value):
        _setProfile(value);
      case Err():
        state = state.copyWith(isLoading: false);
    }
  }

  /// The user has read that the link was too old.
  void forgetExpiredLink() {
    if (state.hasExpiredLink) state = state.copyWith(hasExpiredLink: false);
  }

  Future<Result<UserProfile>> pickHandle(String handle) async {
    final user = state.user;
    final result = await ref.read(accountRepositoryProvider).pickHandle(handle);

    if (result case Ok(:final value)) {
      if (ref.mounted && state.user?.id == user?.id) _setProfile(value);
    }

    return result;
  }

  /// Makes [jpeg] the user's photo, or takes the photo away.
  Future<Result<void>> changePhoto(Uint8List? jpeg) async {
    final user = state.user;
    final result = await ref.read(accountRepositoryProvider).changePhoto(jpeg);

    if (result case Ok(:final value)) {
      if (ref.mounted && state.user?.id == user?.id) _setProfile(value);
    }

    return result;
  }

  Future<Result<void>> changePassword(String password) async {
    final result = await ref
        .read(accountRepositoryProvider)
        .changePassword(password);
    if (result is Ok && ref.mounted) {
      state = state.copyWith(needsNewPassword: false);
    }

    return result;
  }

  /// Deletes the account and everything in it. The lists on this phone stay,
  /// and a next account can take them over.
  Future<Result<void>> deleteAccount() async {
    final store = ref.read(localStoreProvider);
    final result = await ref.read(accountRepositoryProvider).deleteAccount();
    if (result is Ok) SyncedCopy.forgetAll(store);

    return result;
  }

  void _onChange(AccountChange change) {
    switch (change) {
      case UserSignedIn(:final user, :final needsNewPassword):
        _signIn(user, needsNewPassword: needsNewPassword);
      case UserSignedOut():
        state = const AccountState();
        _save('');
      case LinkExpired():
        // Someone who is signed in doesn't need the link.
        if (!state.isSignedIn) state = const AccountState(hasExpiredLink: true);
    }
  }

  void _signIn(SignedInUser user, {required bool needsNewPassword}) {
    final isSameUser = state.user?.id == user.id;
    state = AccountState(
      user: user,
      profile: isSameUser ? state.profile : null,
      isLoading: true,
      needsNewPassword: needsNewPassword,
    );
    unawaited(refresh());
  }

  void _setProfile(UserProfile profile) {
    state = state.copyWith(profile: profile, isLoading: false);
    _save(jsonEncode(profile.toJson()));
  }

  void _save(String text) {
    unawaited(ref.read(localStoreProvider).write(StoreKey.userProfile, text));
  }

  /// Null when nothing is saved, or when it belongs to another account.
  UserProfile? _readSaved(String userId) {
    final text = ref.read(localStoreProvider).read(StoreKey.userProfile);
    if (text == null || text.isEmpty) return null;

    try {
      final json = jsonDecode(text);
      if (json is! Map<String, Object?>) return null;

      final profile = UserProfile.fromJson(json);

      return profile.id == userId ? profile : null;
    } on Exception catch (error) {
      _log.warning('Could not read the saved profile', error);

      return null;
    }
  }
}
