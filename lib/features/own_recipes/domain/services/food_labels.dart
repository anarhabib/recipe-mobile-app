/// Tells from what the phone sees in a photo whether there is food in it.
abstract final class FoodLabels {
  /// Low on purpose: a wrong "no" annoys more than a wrong "yes", which
  /// people can still report.
  static const _leastSure = 0.3;

  /// The names for food of Google's ML Kit (Android) in small letters.
  /// Apple's Vision calls all of it "food".
  static const _names = {
    'food',
    'cuisine',
    'meal',
    'lunch',
    'supper',
    'eating',
    'fast food',
    'bento',
    'cheeseburger',
    'hot dog',
    'pizza',
    'sushi',
    'pho',
    'couscous',
    'pasteles',
    'bread',
    'cake',
    'cookie',
    'pie',
    'icing',
    'gelato',
    'fruit',
    'vegetable',
    'juice',
    'coffee',
    'cappuccino',
  };

  /// [labels] are names with how sure the phone is, from 0 to 1.
  static bool showFood(Map<String, double> labels) {
    return labels.entries.any(
      (label) =>
          label.value >= _leastSure && _names.contains(label.key.toLowerCase()),
    );
  }
}
