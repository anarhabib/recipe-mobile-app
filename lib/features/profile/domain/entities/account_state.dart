import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/flags/user_plan.dart';
import 'package:nush/features/profile/domain/entities/signed_in_user.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';
import 'package:nush/features/profile/domain/services/avatar_url.dart';

part 'account_state.freezed.dart';

/// The account of this phone. The app works without one.
@freezed
abstract class AccountState with _$AccountState {
  const factory({
    /// Null when nobody is signed in.
    SignedInUser? user,

    /// Null while it isn't loaded yet, or couldn't be.
    UserProfile? profile,
    @Default(false) bool isLoading,

    /// The user came from the "forgot password" email and must pick a new
    /// password.
    @Default(false) bool needsNewPassword,

    /// The link from an email was too old, so nobody was signed in.
    @Default(false) bool hasExpiredLink,
  }) = _AccountState;

  const new _();

  bool get isSignedIn => user != null;

  String? get handle => profile?.handle;

  /// The address of the photo the user picked, or else Google's.
  String? get photoUrl {
    return switch (profile) {
      UserProfile(:final id, :final photo?) => AvatarUrl.of(id, photo),
      _ => user?.photoUrl,
    };
  }

  /// The full name from Google. Null without one.
  String? get fullName {
    final name = user?.fullName?.trim() ?? '';

    return name.isEmpty ? null : name;
  }

  /// What the app calls the user: the first name from Google, or else the
  /// picked `@name`. Null when there is neither.
  String? get firstName {
    return fullName?.split(RegExp(r'\s+')).first ?? handle;
  }

  UserPlan get plan => profile?.plan ?? UserPlan.free;

  /// Signed in, but something is still missing.
  bool get needsSomething => needsNewPassword || needsHandle;

  /// Signed in, and the server says there is no name yet.
  bool get needsHandle => profile != null && handle == null;
}
