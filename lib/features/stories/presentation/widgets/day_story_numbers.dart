import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/stories/domain/entities/day_story.dart';
import 'package:mise/features/stories/presentation/widgets/day_story_line.dart';
import 'package:mise/features/stories/presentation/widgets/day_story_rings.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// The glass card with the day's rings and their numbers next to the goals.
class DayStoryNumbers extends StatelessWidget {
  const new({
    required this.story,
    required this.showsCalories,
    required this.languageCode,
    super.key,
  });

  final DayStory story;
  final bool showsCalories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    const light = AppColors.onDark;

    return Container(
      padding: const .all(AppSpacing.gap16),
      decoration: BoxDecoration(
        color: light.withValues(alpha: StoryLayout.dayGlass),
        borderRadius: AppRadii.card,
        border: Border.all(color: light.withValues(alpha: AppGlass.darkBorder)),
      ),
      child: Row(
        spacing: AppSpacing.gap16,
        children: [
          DayStoryRings(story: story, showsCalories: showsCalories),
          Expanded(child: _lines(AppLocalizations.of(context))),
        ],
      ),
    );
  }

  Widget _lines(AppLocalizations texts) {
    final number = NumberFormat.decimalPattern(languageCode);
    final proteinGoal = story.proteinGoal;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        if (showsCalories)
          DayStoryLine(
            name: texts.storyCalories,
            color: AppColors.saffron,
            amount: number.format(story.calories.round()),
            goal: texts.storyCaloriesGoal(number.format(story.calorieGoal)),
          ),
        DayStoryLine(
          name: texts.storyProteinName,
          color: AppColors.oliveLight,
          amount: texts.gramsShort(story.protein.round()),
          goal: story.isProteinReached
              ? texts.storyProteinReached(proteinGoal)
              : texts.storyProteinGoal(proteinGoal),
        ),
      ],
    );
  }
}
