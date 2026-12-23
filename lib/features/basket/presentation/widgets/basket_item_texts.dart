import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_typography.dart';

/// Up to two lines of one item: [first], and something smaller under it.
class BasketItemTexts extends StatelessWidget {
  const new({
    required this.first,
    required this.second,
    this.textAlign = .start,
    super.key,
  });

  /// Null leaves only the other line.
  final Widget? first;

  /// Null leaves only the first line.
  final String? second;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final second = this.second;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        ?first,
        if (second != null)
          Text(
            second,
            textAlign: textAlign,
            style: AppTypography.captionSmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
