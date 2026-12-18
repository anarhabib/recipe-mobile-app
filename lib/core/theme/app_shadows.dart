import 'package:flutter/painting.dart';

/// Soft shadows, with the sizes and colors used in `design/screens/`.
abstract final class AppShadows {
  /// Small light pieces, such as the pill inside the Welcome headline.
  static const small = [
    BoxShadow(color: Color(0x1F28380A), blurRadius: 16, offset: Offset(0, 6)),
  ];

  /// Light cards, tags and buttons. The default choice.
  static const soft = [
    BoxShadow(color: Color(0x2428380A), blurRadius: 24, offset: Offset(0, 10)),
  ];

  static const darkButton = [
    BoxShadow(color: Color(0x3328380A), blurRadius: 20, offset: Offset(0, 8)),
  ];

  static const oliveButton = [
    BoxShadow(color: Color(0x4D28380A), blurRadius: 20, offset: Offset(0, 8)),
  ];

  /// Plain glass cards and chips (`docs/DESIGN.md` §1b).
  static const glass = [
    BoxShadow(color: Color(0x1A18200C), blurRadius: 28, offset: Offset(0, 10)),
  ];

  /// The floating tab bar.
  static const glassBar = [
    BoxShadow(color: Color(0x2E18200C), blurRadius: 34, offset: Offset(0, 14)),
  ];

  /// Each glass circle of the tab bar, and the Search circle.
  static const navCircle = [
    BoxShadow(color: Color(0x2918200C), blurRadius: 24, offset: Offset(0, 10)),
  ];

  /// The white circle behind the open tab's icon.
  static const navActive = [
    BoxShadow(color: Color(0x3818200C), blurRadius: 22, offset: Offset(0, 8)),
  ];

  /// Tinted glass buttons.
  static const glassTinted = [
    BoxShadow(color: Color(0x3318200C), blurRadius: 22, offset: Offset(0, 8)),
  ];

  static const toast = [
    BoxShadow(color: Color(0x4018200C), blurRadius: 40, offset: Offset(0, 20)),
  ];

  /// The big plate on the light Welcome background.
  static const plate = [
    BoxShadow(color: Color(0x4028380A), blurRadius: 60, offset: Offset(0, 30)),
  ];

  /// The plate on the olive recipe card. An olive shadow wouldn't show there.
  static const plateOnCard = [
    BoxShadow(color: Color(0x40000000), blurRadius: 40, offset: Offset(0, 20)),
  ];

  /// White text over a photo, such as the Welcome headline.
  static const textOnPhoto = [
    Shadow(color: Color(0x40000000), blurRadius: 18, offset: Offset(0, 2)),
  ];

  /// A sheet lying over a photo, such as on Recipe detail.
  static const sheet = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 30, offset: Offset(0, -10)),
  ];

  /// The big plate on the olive top of Recipe detail.
  static const plateOnOlive = [
    BoxShadow(color: Color(0x4D000000), blurRadius: 50, offset: Offset(0, 30)),
  ];
}
