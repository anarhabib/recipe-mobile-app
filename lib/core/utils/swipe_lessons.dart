/// How many swipes of their own it takes until a swipe hint stops playing.
abstract final class SwipeLessons {
  static const needed = 3;

  /// The swipes counted in [saved]. Older versions saved `true` after the
  /// first one: that counts as none, so the hint plays again.
  static int countIn(String? saved) => int.tryParse(saved ?? '') ?? 0;
}
