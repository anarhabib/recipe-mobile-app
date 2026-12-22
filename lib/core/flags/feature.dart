/// A feature that can be switched on, off or into Plus from the server,
/// without a new app version.
///
/// Add a value when the work on a new feature starts. It is off until the
/// table `feature_flags` has a row that switches it on.
enum Feature {
  /// Ordering the basket from a market (Phase 7).
  ordering('ordering'),

  /// "Continue with Google" on the sign-in page.
  googleSignIn('google_sign_in'),

  /// The automatic week menu, a part of Nush Plus (Phase 9).
  weekMenu('week_menu'),

  /// "Continue with Apple". Needs the paid Apple account (Phase 6).
  appleSignIn('apple_sign_in');

  new(this.code);

  /// The `key` of its row in the table `feature_flags`.
  final String code;

  /// The value written as [code], or `null` if this app doesn't know it.
  static Feature? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
