import 'package:nush/features/profile/domain/entities/signed_in_user.dart';

/// Something that happened to the sign-in, also outside the app: a link in
/// an email or the Google page in the browser.
sealed class AccountChange {
  const new();
}

final class UserSignedIn extends AccountChange {
  const new(this.user, {this.needsNewPassword = false});

  final SignedInUser user;

  /// Signed in through the "forgot password" email.
  final bool needsNewPassword;
}

final class UserSignedOut extends AccountChange {
  const new();
}

/// The link from the email was too old or already used.
final class LinkExpired extends AccountChange {
  const new();
}
