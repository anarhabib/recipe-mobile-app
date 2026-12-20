/// What a healthy serving may not have too much of, in grams. The sources
/// are in `docs/HEALTHY_FOOD.md`.
enum HealthLimit {
  salt(good: 1.725, most: 5),
  saturates(good: 4, most: 11),
  addedSugar(good: 10, most: 25);

  new({required this.good, required this.most});

  /// Above this the dish gets a note.
  final double good;

  /// Above this the dish isn't healthy any more.
  final double most;
}
