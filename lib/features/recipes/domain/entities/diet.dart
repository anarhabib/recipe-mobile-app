/// A diet a recipe fits. The label for each value is in the ARB files.
enum Diet {
  halal('halal'),
  vegetarian('vegetarian'),
  glutenFree('gluten_free');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static Diet? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
