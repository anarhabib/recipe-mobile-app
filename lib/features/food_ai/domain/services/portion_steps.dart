/// How much of one of our dishes was eaten, in half servings.
abstract final class PortionSteps {
  static const step = 0.5;
  static const least = 0.5;
  static const most = 10.0;

  static bool canLess(double portion) => portion > least;

  static bool canMore(double portion) => portion < most;

  static double less(double portion) => (portion - step).clamp(least, most);

  static double more(double portion) => (portion + step).clamp(least, most);
}
