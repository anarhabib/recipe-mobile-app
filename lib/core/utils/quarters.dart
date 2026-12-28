/// Counted amounts the way spoons and knives give them: in quarters.
abstract final class Quarters {
  static const _fractions = {1: '1/4', 2: '1/2', 3: '3/4'};
  static const _noBreakSpace = '\u00A0';

  /// [amount] to the nearest quarter. Never zero for something that is there.
  static double round(double amount) {
    if (amount <= 0) return 0;

    final quarters = (amount * 4).round();

    return (quarters < 1 ? 1 : quarters) / 4;
  }

  /// [amount] as `3/4` or `1 1/2`. Null when it is a whole number, which is
  /// written the way the language writes numbers.
  static String? fraction(double amount) {
    final quarters = (round(amount) * 4).toInt();
    final part = _fractions[quarters % 4];
    if (part == null) return null;

    final whole = quarters ~/ 4;

    return whole == 0 ? part : '$whole$_noBreakSpace$part';
  }
}
