/// What an email address and a new password must look like. Only the server
/// knows whether they are right.
abstract final class SignInRules {
  static const minPasswordLength = 8;

  /// Only finds typing mistakes. The confirmation email is the real check.
  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static bool isEmail(String text) => _email.hasMatch(text);

  static bool isLongEnough(String password) {
    return password.length >= minPasswordLength;
  }
}
