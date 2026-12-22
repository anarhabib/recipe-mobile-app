import 'dart:ui';

/// Sizes of the story cards and the share page (`docs/DESIGN.md` §7,
/// `design/screens/StoryCooked.dc.html` and `ShareSheet.dc.html`).
abstract final class StoryLayout {
  /// Every card is drawn at this size and saved three times larger:
  /// 1080 × 1920, Instagram's story size.
  static const card = Size(360, 640);
  static const double pixelRatio = 3;

  /// Text keeps out of the top 80 and the bottom 110: Instagram draws its
  /// own buttons there. [pillTop] and [headlineBottom] respect that.
  static const double side = 22;
  static const double pillTop = 88;
  static const double pillLeft = 20;
  static const double pillHeight = 36;
  static const double statsHeight = 44;
  static const double divider = 1;
  static const double pillDividerHeight = 16;
  static const double statDividerHeight = 22;
  static const double headlineBottom = 122;
  static const double statsGap = 4;

  /// The dish's letters, largest first, and the most lines it may take.
  static const List<double> dishSizes = [46, 38, 32, 28];
  static const int dishLines = 3;

  /// The dark shades over the photo, so white text stays readable.
  static const double topShade = 190;
  static const double bottomShade = 460;
  static const double topShadeAlpha = 0.55;
  static const List<double> bottomShadeAlphas = [0, 0.6, 0.85];
  static const List<double> bottomShadeStops = [0, 0.4, 1];

  /// Dark glass on the card. Blurring isn't saved reliably in a picture,
  /// so the pills are a little darker than the design's 46–50%.
  static const double glassAlpha = 0.58;
  static const double dateAlpha = 0.86;
  static const double unitAlpha = 0.78;
  static const double dividerAlpha = 0.3;
  static const double statDividerAlpha = 0.22;

  /// The small card on the user's own photo. It is darker than the pills:
  /// nothing shades that photo, and it can be a white plate.
  static const double stickerWidth = 268;
  static const double stickerAlpha = 0.74;
  static const double stickerPhoto = 64;
  static const double stickerTop = 288;
  static const double stickerRoom = 12;

  /// In degrees.
  static const double stickerTilt = -3;

  /// The share page.
  /// The preview takes what the page has left, between these heights.
  static const double previewHeight = 300;
  static const double previewMinHeight = 160;

  /// Everything on the page but the preview: header, sheet title and
  /// buttons.
  static const double pageWithoutPreview = 580;
  static const double backdropBlur = 6;
  static const double backdropDim = 0.45;
  static const double mainButton = 58;
  static const double mainKnob = 46;
  static const double knobGap = 6;
  static const double arrow = 22;
  static const double sideButton = 48;
  static const double glassFill = 0.5;
}
