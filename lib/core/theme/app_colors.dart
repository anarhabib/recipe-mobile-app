import 'dart:ui';

/// Every interface color, copied from `docs/DESIGN.md` §1.
abstract final class AppColors {
  static const background = Color(0xFFF4F5F1);
  static const surface = Color(0xFFFFFFFF);

  /// 1 px borders of cards and chips.
  static const line = Color(0xFFE9EBE4);

  /// The warm white ring around round dish photos (§1d).
  static const paper = Color(0xFFFBFCF7);
  static const ink = Color(0xFF18200C);
  static const muted = Color(0xFF5C6650);
  static const olive = Color(0xFF4E6A0F);
  static const oliveLight = Color(0xFFC9D77A);
  static const oliveTint = Color(0xFFDCE6C2);
  static const track = Color(0xFFE4E9D6);
  static const saffron = Color(0xFFF0A830);

  /// An accent for dots and bars. Too light for small text: 3.92:1 on
  /// [background], and we need 4.5:1.
  static const tomato = Color(0xFFD9481C);

  /// Tomato on dark glass, such as the Diary's inner ring. Plain [tomato] is
  /// too dark there: under the 3:1 that shapes need.
  static const tomatoOnDark = Color(0xFFF27A52);

  static const darkSurface = Color(0xFF2C3620);
  static const darkTrack = Color(0xFF3A4628);

  /// Longer text on dark screens, such as a step of How to make.
  static const softOnDark = Color(0xFFD5DCC4);

  /// The dark shade over full-screen photos, such as Welcome's.
  static const photoShade = Color(0xFF0C0E0A);

  /// The small grab handle at the top of a sheet. Decoration only.
  static const sheetHandle = Color(0xFFC5CCB4);

  /// Text and icons on photos and on always-dark glass, in both modes.
  static const onDark = Color(0xFFFFFFFF);
}
