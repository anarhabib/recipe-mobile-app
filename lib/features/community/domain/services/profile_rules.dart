/// The limits of what users write about themselves. The table `profiles`
/// checks the same ones.
abstract final class ProfileRules {
  static const maxNameLength = 40;
  static const maxBioLength = 160;

  /// People are searched for from this many letters on.
  static const minSearchLength = 2;
}
