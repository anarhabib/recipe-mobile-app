/// The rules of the `@name`. The table `profiles` checks the same ones, and
/// also that nobody else has the name.
abstract final class HandleRules {
  static const minLength = 3;
  static const maxLength = 20;

  static final _form = RegExp(
    '^[a-z][a-z0-9_]{${minLength - 1},${maxLength - 1}}\$',
  );
  static final _notAllowed = RegExp('[^a-z0-9_]');

  static bool isValid(String handle) => _form.hasMatch(handle);

  /// What stays of [typed] in the field: small Latin letters, digits and _.
  /// Other letters, such as ə, are left out.
  static String clean(String typed) {
    final allowed = typed.toLowerCase().replaceAll(_notAllowed, '');

    return allowed.length <= maxLength
        ? allowed
        : allowed.substring(0, maxLength);
  }
}
