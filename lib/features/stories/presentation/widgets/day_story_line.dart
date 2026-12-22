import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// A dot in the ring's color with its name, over the amount and its goal.
class DayStoryLine extends StatelessWidget {
  const new({
    required this.name,
    required this.color,
    required this.amount,
    required this.goal,
    super.key,
  });

  final String name;
  final Color color;
  final String amount;

  /// The rest of the line after [amount], such as " / 50 q".
  final String goal;

  @override
  Widget build(BuildContext context) {
    final soft = AppStoryTypography.stickerNumbers.copyWith(
      color: AppColors.onDark.withValues(alpha: StoryLayout.softAlpha),
    );

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          spacing: AppSpacing.gap6,
          children: [
            SizedBox.square(
              dimension: StoryLayout.dot,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color, shape: .circle),
              ),
            ),
            Text(name, style: soft),
          ],
        ),
        Text.rich(
          TextSpan(
            text: amount,
            style: AppStoryTypography.goalNumber,
            children: [TextSpan(text: goal, style: soft)],
          ),
        ),
      ],
    );
  }
}
