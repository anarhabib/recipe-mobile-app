/// How often the user does sport in a week, which people know better than how
/// active they are.
///
/// [factor] is the physical activity level: how many times the resting
/// calories a whole day needs. How the numbers come from *Human energy
/// requirements* (FAO/WHO/UNU, 2004) is in `docs/NUTRITION_GOALS.md`.
enum ActivityLevel {
  noSport(1.4),

  /// Once or twice a week.
  someSport(1.5),

  /// Three or four times a week.
  regularSport(1.6),

  /// Five to seven times a week.
  dailySport(1.75),

  /// Hard physical work, or training twice a day.
  hardWork(2);

  new(this.factor);

  final double factor;
}
