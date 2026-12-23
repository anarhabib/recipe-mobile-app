import 'dart:typed_data';

import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/domain/entities/account_change.dart';
import 'package:mise/features/profile/domain/entities/sign_in_provider.dart';
import 'package:mise/features/profile/domain/entities/signed_in_user.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';

/// Accounts on our server. Who is signed in is remembered on the phone.
abstract interface class AccountRepository {
  /// Who is signed in now, also without internet.
  SignedInUser? get user;

  Stream<AccountChange> get changes;

  /// Makes an account. The server sends an email with a link, and the user
  /// is signed in when they open it on this phone.
  Future<Result<void>> signUp({
    required String email,
    required String password,
  });

  Future<Result<void>> logIn({required String email, required String password});

  /// Opens the provider's page in the browser. [changes] tells when the user
  /// is back and signed in.
  Future<Result<void>> continueWith(SignInProvider provider);

  /// Sends an email with a link to pick a new password.
  Future<Result<void>> sendPasswordLink(String email);

  Future<Result<void>> changePassword(String password);

  /// The profile of the signed-in user. Its handle is null when they haven't
  /// picked one.
  Future<Result<UserProfile>> loadProfile();

  Future<Result<UserProfile>> pickHandle(String handle);

  /// Makes [jpeg] the photo that others see too, or takes it away when it
  /// is null. Gives the changed profile.
  Future<Result<UserProfile>> changePhoto(Uint8List? jpeg);

  /// Always works on this phone, also without internet.
  Future<void> logOut();

  /// Deletes the account and everything the server knows about it.
  Future<Result<void>> deleteAccount();
}
