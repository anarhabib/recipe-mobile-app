import 'dart:ui';

/// Colors for drawing food, from `docs/DESIGN.md` §1. Not for the interface.
abstract final class AppFoodColors {
  static const rice = Color(0xFFF4EBD3);
  static const greens = Color(0xFF5E8A22);
  static const tomato = Color(0xFFE2502A);
  static const avocado = Color(0xFFC9D77A);
  static const carrot = Color(0xFFF29A38);
  static const lamb = Color(0xFF8A4B2A);

  // Toppings on the Welcome plate, from `design/screens/Main.dc.html`.
  static const tomatoSkin = Color(0xFFC23A16);
  static const tomatoFlesh = Color(0xFFF27A52);
  static const herb = Color(0xFF9DB33E);
  static const carrotStick = Color(0xFFD9771E);
  static const darkLeaf = Color(0xFF3F6614);
  static const pepper = Color(0xFF18200C);
  static const eggWhite = Color(0xFFFFFFFF);
  static const yolk = Color(0xFFF0A830);
}
