/// Why others don't see something the user shared.
enum HiddenReason {
  /// It has a word that isn't allowed. Changing it shows it again.
  words('words'),

  /// Three people reported it, and we haven't looked yet.
  reports('reports'),

  /// We looked, and it stays hidden.
  removed('removed');

  new(this.code);

  final String code;

  /// A reason from a newer server counts as [removed]: hidden for sure.
  static HiddenReason fromCode(Object? code) {
    return values.firstWhere(
      (reason) => reason.code == code,
      orElse: () => removed,
    );
  }
}
