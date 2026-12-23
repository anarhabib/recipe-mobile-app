import 'dart:async';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/photos/own_photo_remote.dart';
import 'package:nush/features/profile/data/sources/account_failures.dart';
import 'package:nush/features/profile/data/sources/avatar_remote.dart';
import 'package:nush/features/profile/domain/entities/account_change.dart';
import 'package:nush/features/profile/domain/entities/sign_in_provider.dart';
import 'package:nush/features/profile/domain/entities/signed_in_user.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';
import 'package:nush/features/profile/domain/repositories/account_repository.dart';
import 'package:nush/features/profile/domain/services/avatar_url.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Accounts with Supabase Auth, and the table `profiles`.
class SupabaseAccountRepository implements AccountRepository {
  const new(
    this._client, {
    required this._photos,
    required this._cookedPhotos,
    required this._avatars,
  });

  /// Brings the user back from an email or the browser. The same address is
  /// in AndroidManifest.xml, in Info.plist and in Supabase's redirect URLs.
  static const _backToApp = 'nush://account';

  static const _timeout = Duration(seconds: 15);
  static const _profileColumns = 'id, handle, plan, photo';
  static final _log = Logger('SupabaseAccountRepository');

  final SupabaseClient _client;
  final OwnPhotoRemote _photos;
  final OwnPhotoRemote _cookedPhotos;
  final AvatarRemote _avatars;

  GoTrueClient get _auth => _client.auth;

  @override
  SignedInUser? get user => _userOf(_auth.currentUser);

  @override
  Stream<AccountChange> get changes {
    return _auth.onAuthStateChange.transform(
      StreamTransformer.fromHandlers(
        handleData: (data, sink) {
          final change = _changeOf(data);
          if (change != null) sink.add(change);
        },
        handleError: (error, _, sink) {
          if (_isExpiredLink(error)) sink.add(const LinkExpired());
        },
      ),
    );
  }

  @override
  Future<Result<void>> signUp({
    required String email,
    required String password,
  }) {
    return _run(() async {
      final answer = await _auth.signUp(
        email: email,
        password: password,
        emailRedirectTo: _backToApp,
      );
      // For an address that has an account, the server sends no email and
      // answers with a user without any way to sign in.
      if (answer.user?.identities?.isEmpty ?? false) {
        throw const AccountFailure(AccountProblem.emailTaken);
      }
    });
  }

  @override
  Future<Result<void>> logIn({
    required String email,
    required String password,
  }) {
    return _run(
      () => _auth.signInWithPassword(email: email, password: password),
    );
  }

  @override
  Future<Result<void>> continueWith(SignInProvider provider) {
    return _run(() async {
      final isOpen = await _auth.signInWithOAuth(
        switch (provider) {
          SignInProvider.google => OAuthProvider.google,
          SignInProvider.apple => OAuthProvider.apple,
        },
        redirectTo: _backToApp,
        authScreenLaunchMode: LaunchMode.externalApplication,
      );
      if (!isOpen) throw const DataFailure('No browser');
    });
  }

  @override
  Future<Result<void>> sendPasswordLink(String email) {
    return _run(
      () => _auth.resetPasswordForEmail(email, redirectTo: _backToApp),
    );
  }

  @override
  Future<Result<void>> changePassword(String password) {
    return _run(() => _auth.updateUser(UserAttributes(password: password)));
  }

  @override
  Future<Result<UserProfile>> loadProfile() => _run(_loadProfile);

  @override
  Future<Result<UserProfile>> pickHandle(String handle) {
    return _run(() async {
      // Picked on another phone in the meantime: that name stays.
      final profile = await _loadProfile();
      if (profile.handle != null) return profile;

      final row = await _client
          .from('profiles')
          .insert({'id': profile.id, 'handle': handle})
          .select(_profileColumns)
          .single();

      return UserProfile.fromJson(row);
    });
  }

  @override
  Future<Result<UserProfile>> changePhoto(Uint8List? jpeg) {
    return _run(() async {
      final profile = await _loadProfile();
      await _avatars.replace(profile.id, jpeg);

      return await _loadProfile();
    });
  }

  @override
  Future<void> logOut() async {
    // The phone forgets the user first, and only then the server is told.
    final result = await _run(_auth.signOut);
    if (result case Err(:final failure)) {
      _log.info('Signed out only on this phone', failure);
    }
  }

  @override
  Future<Result<void>> deleteAccount() async {
    final result = await _run(() async {
      // Before the account: afterwards nobody may delete them.
      final userId = _auth.currentUser?.id;
      if (userId != null) {
        await _photos.removeAll(userId);
        await _cookedPhotos.removeAll(userId);
        await _avatars.removeAll(userId);
      }

      await _client.rpc<void>('delete_my_account');
    });
    if (result is Ok) await logOut();

    return result;
  }

  Future<UserProfile> _loadProfile() async {
    final id = _auth.currentUser?.id;
    if (id == null) throw const DataFailure('Nobody is signed in');

    final row = await _client
        .from('profiles')
        .select(_profileColumns)
        .eq('id', id)
        .maybeSingle();

    return row == null ? UserProfile(id: id) : UserProfile.fromJson(row);
  }

  Future<Result<T>> _run<T>(Future<T> Function() ask) async {
    try {
      return Ok(await ask().timeout(_timeout));
    } on Failure catch (failure) {
      return Err(failure);
    } on Exception catch (error) {
      final failure = AccountFailures.of(error);
      _log.info('The account request failed', failure);

      return Err(failure);
    }
  }

  static AccountChange? _changeOf(AuthState data) {
    final user = _userOf(data.session?.user);

    return switch (data.event) {
      AuthChangeEvent.signedIn when user != null => UserSignedIn(user),
      AuthChangeEvent.passwordRecovery when user != null => UserSignedIn(
        user,
        needsNewPassword: true,
      ),
      AuthChangeEvent.signedOut => const UserSignedOut(),
      _ => null,
    };
  }

  static bool _isExpiredLink(Object error) {
    if (error is! AuthException) return false;

    final failure = AccountFailures.of(error);

    return failure is AccountFailure &&
        failure.problem == AccountProblem.linkExpired;
  }

  static SignedInUser? _userOf(User? user) {
    if (user == null) return null;

    final fullName = user.userMetadata?['full_name'];
    final photo = user.userMetadata?['avatar_url'];

    return SignedInUser(
      id: user.id,
      email: user.email ?? '',
      fullName: fullName is String ? fullName : null,
      photoUrl: photo is String ? AvatarUrl.sharp(photo) : null,
    );
  }
}
