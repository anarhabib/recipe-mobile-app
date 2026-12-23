/// The limits of a family. The database checks the same ones
/// (`supabase/migrations/20261223030000_families.sql`).
abstract final class FamilyRules {
  static const maxNameLength = 40;
  static const maxMembers = 20;
  static const codeLength = 10;

  static final _notInCode = RegExp('[^a-z0-9]');

  /// The code in what the user typed or pasted: the code itself, also with
  /// spaces or capital letters, or a link that ends with it. Null when it
  /// can't be one.
  static String? codeIn(String typed) {
    final last = typed.trim().toLowerCase().split('/').last;
    final code = last.replaceAll(_notInCode, '');

    return code.length == codeLength ? code : null;
  }
}
