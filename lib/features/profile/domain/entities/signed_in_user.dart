import 'package:freezed_annotation/freezed_annotation.dart';

part 'signed_in_user.freezed.dart';

/// Who is signed in, as the sign-in service knows them.
@freezed
abstract class SignedInUser with _$SignedInUser {
  const factory({
    required String id,
    required String email,

    /// The full name from Google. Null for an account made with an email.
    String? fullName,

    /// The address of the photo from Google. Null for an account made with
    /// an email.
    String? photoUrl,
  }) = _SignedInUser;
}
