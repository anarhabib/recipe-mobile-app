import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/widgets/progress_ring.dart';
import 'package:nush/features/stories/domain/entities/day_story.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// Calories around protein. Without calories, protein takes the big ring.
class DayStoryRings extends StatelessWidget {
  const new({required this.story, required this.showsCalories, super.key});

  final DayStory story;
  final bool showsCalories;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: StoryLayout.dayRing,
      child: Stack(
        alignment: .center,
        children: [
          if (showsCalories)
            _ring(story.calorieShare, StoryLayout.dayRing, AppColors.saffron),
          _ring(
            story.proteinShare,
            showsCalories ? StoryLayout.dayInnerRing : StoryLayout.dayRing,
            AppColors.oliveLight,
          ),
        ],
      ),
    );
  }

  // Drawn at once: the card is a picture.
  Widget _ring(double share, double size, Color color) {
    return ProgressRing(
      value: share,
      size: size,
      strokeWidth: StoryLayout.dayRingStroke,
      color: color,
      trackColor: AppColors.darkTrack,
    );
  }
}
