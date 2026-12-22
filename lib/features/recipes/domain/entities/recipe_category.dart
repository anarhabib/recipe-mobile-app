/// A kind of dish, as the data stores it on each recipe.
///
/// Discover's choices are `MealCategory` values. Fit is one of them but is
/// not stored here: it is worked out from each recipe's nutrition.
enum RecipeCategory {
  bowl('bowl'),
  breakfast('breakfast'),
  fastFood('fast-food'),
  hearty('hearty'),
  soup('soup'),
  sweets('sweets');

  new(this.code);

  /// How the value is written in the data.
  final String code;

  /// The value written as [code], or `null` if the app doesn't know it.
  static RecipeCategory? fromCode(String code) {
    for (final value in values) {
      if (value.code == code) return value;
    }

    return null;
  }
}
