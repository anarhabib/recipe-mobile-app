/// What an ingredient's amount counts. The label for each value is in the
/// ARB files, because Russian needs plurals (1 лист, 2 листа, 5 листов).
enum IngredientUnit {
  gram('g'),
  piece('piece'),
  sheet('sheet'),
  tablespoon('tbsp'),
  clove('clove');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static IngredientUnit? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
