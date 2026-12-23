import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/core/widgets/nush_logo.dart';

/// "nush." at the top right of a story card without a brand pill, in the
/// card's own text color.
class StoryWordmark extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const NushLogo(
      style: AppStoryTypography.wordmark,
      dotColor: AppColors.saffron,
    );
  }
}
