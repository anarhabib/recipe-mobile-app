/// Who can see an own recipe. Everyone comes later (Phase 8).
enum RecipeAudience {
  onlyMe('private'),

  /// The members of the user's family.
  family('family'),
  followers('followers');

  new(this.code);

  /// What the column `visibility` has.
  final String code;

  /// An answer this app doesn't know shows the recipe to nobody.
  static RecipeAudience fromCode(String code) {
    return values.firstWhere((it) => it.code == code, orElse: () => onlyMe);
  }
}
