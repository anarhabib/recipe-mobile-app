import 'dart:ui';

/// The colors of dark mode (`design/screens/DarkMode.dc.html`). Each one
/// keeps text at 4.5:1 on [background], also over the brightest glow.
abstract final class AppDarkColors {
  /// A deep olive black, not pure black.
  static const background = Color(0xFF12160D);

  /// Solid cards and sheets. Glass shows it at its usual opacity, so a
  /// card stays a little lighter than the screen.
  static const surface = Color(0xFF2A3022);
  static const line = Color(0xFF2E3624);
  static const ink = Color(0xFFEEF1E6);
  static const muted = Color(0xFFA7B096);
  static const track = Color(0xFF2E3624);
  static const oliveTint = Color(0xFF3A4628);

  /// Selected chips and main buttons turn light, with ink text.
  static const inverse = Color(0xFFF4F5F1);
}
