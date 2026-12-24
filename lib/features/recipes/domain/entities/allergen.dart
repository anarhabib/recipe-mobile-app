/// The 14 allergens that EU food labels have to name. The label for each
/// value is in the ARB files.
enum Allergen {
  gluten('gluten'),
  milk('milk'),
  eggs('eggs'),
  fish('fish'),
  crustaceans('crustaceans'),
  molluscs('molluscs'),
  peanuts('peanuts'),
  treeNuts('tree_nuts'),
  soy('soy'),
  sesame('sesame'),
  celery('celery'),
  mustard('mustard'),
  sulphites('sulphites'),
  lupin('lupin');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static Allergen? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
