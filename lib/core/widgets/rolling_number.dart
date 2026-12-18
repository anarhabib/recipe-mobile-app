import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/digit_drum.dart';

/// A number whose digits roll like drums when [value] changes (animation 18
/// in `docs/DESIGN.md`). Each digit starts a little after the one on its
/// left.
///
/// [format] puts in the thousands separators of the app's language. Screen
/// readers hear [semanticLabel] once, not each digit. Give [style] tabular
/// figures, so the number keeps its width while it rolls.
class RollingNumber extends StatelessWidget {
  const new({
    required this.value,
    required this.format,
    required this.style,
    required this.semanticLabel,
    super.key,
  });

  final int value;
  final NumberFormat format;
  final TextStyle style;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final characters = format.format(value).split('');

    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: .min,
        children: [
          for (final (index, character) in characters.indexed)
            _character(character, index, characters.length - index),
        ],
      ),
    );
  }

  // [place] counts from the right, so the ones stay the ones when the
  // number gets longer, and every drum rolls from its own old digit.
  Widget _character(String character, int index, int place) {
    final digit = int.tryParse(character);
    if (digit == null) {
      return Text(character, key: ValueKey('mark$place'), style: style);
    }

    return DigitDrum(
      key: ValueKey('digit$place'),
      digit: digit,
      style: style,
      delay: AppDurations.digitStagger * index,
    );
  }
}
