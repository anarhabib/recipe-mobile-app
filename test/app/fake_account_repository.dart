import 'dart:async';
import 'dart:typed_data';

import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/domain/entities/account_change.dart';
import 'package:mise/features/profile/domain/entities/sign_in_provider.dart';
import 'package:mise/features/profile/domain/entities/signed_in_user.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';
import 'package:mise/features/profile/domain/repositories/account_repository.dart';

const anna = SignedInUser(id: 'anna-id', email: 'anna@example.com');

/// A server with one user, [anna]. Nobody is signed in unless [user] is
/// given.
class FakeAccountRepository implements AccountRepository {
  new({this.user, this.profile = const UserProfile(id: 'anna-id')});

  final _changes = StreamController<AccountChange>.broadcast();

  @override
  SignedInUser? user;

  /// Anna's row on the server. Without a handle, she has none.
  UserProfile profile;

  /// When it is set, every request fails with it.
  Failure? failure;

  /// What the app asked for, such as `signUp anna@example.com`.
  final List<String> asked = [];

  @override
  Stream<AccountChange> get changes => _changes.stream;

  /// What a link in an email, or the browser, does.
  void happen(AccountChange change) {
    if (change is UserSignedIn) user = change.user;
    if (change is UserSignedOut) user = null;
    _changes.add(change);
  }

  Future<Result<T>> _answer<T>(String question, T Function() value) async {
    asked.add(question);
    final failure = this.failure;

    return failure == null ? Ok(value()) : Err(failure);
  }

  @override
  Future<Result<void>> signUp({
    required String email,
    required String password,
  }) => _answer('signUp $email', () {});

  @override
  Future<Result<void>> logIn({
    required String email,
    required String password,
  }) => _answer('logIn $email', () => happen(const UserSignedIn(anna)));

  @override
  Future<Result<void>> continueWith(SignInProvider provider) =>
      _answer('continueWith ${provider.name}', () {});

  @override
  Future<Result<void>> sendPasswordLink(String email) =>
      _answer('sendPasswordLink $email', () {});

  @override
  Future<Result<void>> changePassword(String password) =>
      _answer('changePassword', () {});

  @override
  Future<Result<UserProfile>> loadProfile() =>
      _answer('loadProfile', () => profile);

  @override
  Future<Result<UserProfile>> pickHandle(String handle) => _answer(
    'pickHandle $handle',
    () => profile = profile.copyWith(handle: handle),
  );

  @override
  Future<Result<UserProfile>> changePhoto(Uint8List? jpeg) => _answer(
    jpeg == null ? 'removePhoto' : 'changePhoto',
    () => profile = profile.copyWith(photo: jpeg == null ? null : 'new.jpg'),
  );

  @override
  Future<void> logOut() async => happen(const UserSignedOut());

  @override
  Future<Result<void>> deleteAccount() =>
      _answer('deleteAccount', () => happen(const UserSignedOut()));
}
