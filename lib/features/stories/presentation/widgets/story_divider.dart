import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// The thin upright line between parts of a story pill.
class StoryDivider extends StatelessWidget {
  const new({required this.height, required this.alpha, super.key});

  final double height;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: StoryLayout.divider,
      height: height,
      child: ColoredBox(color: AppColors.onDark.withValues(alpha: alpha)),
    );
  }
}
