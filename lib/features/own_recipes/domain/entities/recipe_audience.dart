/// Who can see an own recipe. Family and everyone come later (Phase 8).
enum RecipeAudience {
  onlyMe('private'),
  followers('followers');

  new(this.code);

  /// What the column `visibility` has.
  final String code;

  /// An answer this app doesn't know shows the recipe to nobody.
  static RecipeAudience fromCode(String code) {
    return code == followers.code ? followers : onlyMe;
  }
}
