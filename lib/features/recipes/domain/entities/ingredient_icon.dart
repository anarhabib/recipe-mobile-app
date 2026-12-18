/// The picture for an ingredient. Similar ingredients share one, such as
/// every kind of rice.
///
/// Each value has a drawing in `assets/icons/ingredients/<code>.svg`.
enum IngredientIcon {
  acorn('acorn'),
  apricot('apricot'),
  avocado('avocado'),
  bean('bean'),
  bottle('bottle'),
  bowl('bowl'),
  bread('bread'),
  butter('butter'),
  carrot('carrot'),
  cheese('cheese'),
  citrus('citrus'),
  corn('corn'),
  egg('egg'),
  fish('fish'),
  flower('flower'),
  garlic('garlic'),
  grape('grape'),
  leaf('leaf'),
  leafyGreen('leafy-green'),
  lemon('lemon'),
  meat('meat'),
  milk('milk'),
  nut('nut'),
  onion('onion'),
  pepper('pepper'),
  potato('potato'),
  rice('rice'),
  salt('salt'),
  spice('spice'),
  sprout('sprout'),
  tomato('tomato'),
  water('water'),
  wheat('wheat');

  new(this.code);

  /// How the value is written in the data, and the drawing's file name.
  final String code;

  /// The path of its drawing.
  String get asset => 'assets/icons/ingredients/$code.svg';

  /// The value written as [code], or `null` if the app doesn't know it.
  static IngredientIcon? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
