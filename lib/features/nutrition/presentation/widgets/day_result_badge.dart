import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/features/nutrition/domain/entities/day_result.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// The tiny circle on a day's corner, like the Basket's count: a check when
/// the goal was reached, a line when it wasn't. The sign says it without the
/// color too.
class DayResultBadge extends StatelessWidget {
  const new({required this.result, super.key});

  /// Null shows nothing.
  final DayResult? result;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final (fill, icon) = switch (result) {
      .reached => (colors.primary, Icons.check_rounded),
      .missed => (AppPalette.of(context).tomato, Icons.remove_rounded),
      null => (null, null),
    };

    return SizedBox.square(
      dimension: DiaryLayout.resultBadge,
      child: BlurSwap(
        child: DecoratedBox(
          key: ValueKey(result),
          decoration: BoxDecoration(
            color: fill,
            shape: .circle,
            // Keeps it apart from the ink pill and the tint.
            border: fill == null ? null : Border.all(color: colors.surface),
          ),
          child: Center(
            child: Icon(
              icon,
              size: DiaryLayout.resultIcon,
              color: colors.surface,
            ),
          ),
        ),
      ),
    );
  }
}
