/// How hard a recipe is. The label for each value is in the ARB files.
enum Difficulty {
  easy('easy'),
  medium('medium'),
  hard('hard');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static Difficulty? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
