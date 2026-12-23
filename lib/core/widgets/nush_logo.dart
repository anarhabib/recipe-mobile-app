import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';

/// The "nush." wordmark: the word, then a dot in an accent color.
///
/// Screen readers hear the app's name instead of the lowercase word.
class NushLogo extends StatelessWidget {
  const new({
    required this.style,
    required this.dotColor,
    this.color,
    super.key,
  });

  final TextStyle style;
  final Color dotColor;

  /// The word's color. Null keeps the surrounding text color.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    // The dot is part of the drawing, like the rest of the logo, not
    // punctuation to translate.
    return Semantics(
      label: texts.appTitle,
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          text: texts.logoWordmark,
          children: [
            TextSpan(
              text: '.',
              style: TextStyle(color: dotColor),
            ),
          ],
        ),
        style: style.copyWith(color: color),
        // A drawing: it keeps its size when the phone's text is bigger.
        textScaler: .noScaling,
      ),
    );
  }
}
