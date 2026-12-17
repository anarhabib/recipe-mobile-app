import 'package:flutter/painting.dart';

/// Corner radii, from `docs/DESIGN.md` §3.
abstract final class AppRadii {
  static const tileSmall = BorderRadius.all(Radius.circular(12));
  static const tile = BorderRadius.all(Radius.circular(14));

  static const listCardSmall = BorderRadius.all(Radius.circular(18));
  static const listCard = BorderRadius.all(Radius.circular(22));
  static const listCardLarge = BorderRadius.all(Radius.circular(26));
  static const card = BorderRadius.all(Radius.circular(32));

  /// Bottom sheets touch the screen's bottom edge, so only the top is round.
  static const sheet = BorderRadius.vertical(top: Radius.circular(36));

  /// Larger than any chip or button, so the ends become half circles.
  static const pill = BorderRadius.all(Radius.circular(999));
}
