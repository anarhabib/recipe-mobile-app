/// What a swipe on a recipe card means: right saves the recipe, left shows
/// the next one.
enum SwipeChoice {
  favorite(1),
  skip(-1);

  new(this.direction);

  /// 1 to the right, -1 to the left.
  final int direction;
}
