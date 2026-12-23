import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/features/stories/domain/entities/day_story.dart';
import 'package:nush/features/stories/presentation/widgets/day_story_glows.dart';
import 'package:nush/features/stories/presentation/widgets/day_story_meals.dart';
import 'package:nush/features/stories/presentation/widgets/day_story_numbers.dart';
import 'package:nush/features/stories/presentation/widgets/story_card_frame.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';
import 'package:nush/features/stories/presentation/widgets/story_wordmark.dart';

/// The "Bugünkü nəticə" story card (`design/screens/StoryFitDay.dc.html`):
/// the day's protein in large letters, its rings and its meals.
class DayStoryCard extends StatelessWidget {
  const new({
    required this.story,
    required this.showsCalories,
    required this.languageCode,
    super.key,
  });

  final DayStory story;

  /// Off, the calorie ring and numbers are left out.
  final bool showsCalories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    return StoryCardFrame(
      background: AppColors.ink,
      textColor: AppColors.onDark,
      child: Stack(
        fit: .expand,
        children: [
          const DayStoryGlows(),
          _at(
            StoryLayout.topLine,
            _TopLine(day: story.day, languageCode: languageCode),
          ),
          _at(StoryLayout.dayHeadline, _Headline(story: story)),
          _at(
            StoryLayout.dayNumbersTop,
            DayStoryNumbers(
              story: story,
              showsCalories: showsCalories,
              languageCode: languageCode,
            ),
          ),
          _at(
            StoryLayout.dayMealsTop,
            DayStoryMeals(meals: story.meals, languageCode: languageCode),
          ),
        ],
      ),
    );
  }

  Widget _at(double top, Widget child) {
    return Positioned(
      top: top,
      left: StoryLayout.wideSide,
      right: StoryLayout.wideSide,
      child: child,
    );
  }
}

/// "18 dekabr, cümə" and the wordmark.
class _TopLine extends StatelessWidget {
  const new({required this.day, required this.languageCode});

  final DateTime day;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat.MMMMEEEEd(languageCode).format(day);

    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          toBeginningOfSentenceCase(date, languageCode),
          style: AppStoryTypography.label.copyWith(
            color: AppColors.onDark.withValues(alpha: StoryLayout.softAlpha),
          ),
        ),
        const StoryWordmark(),
      ],
    );
  }
}

/// "Bu gün" over "70 q zülal". Four digits shrink instead of breaking.
class _Headline extends StatelessWidget {
  const new({required this.story});

  final DayStory story;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          story.isToday ? texts.storyToday : texts.storyDayResult,
          style: AppStoryTypography.dayWords,
        ),
        FittedBox(
          fit: .scaleDown,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: texts.gramsShort(story.protein.round()),
                  style: AppStoryTypography.dayNumber.copyWith(
                    color: AppColors.oliveLight,
                  ),
                ),
                TextSpan(
                  text: ' ${texts.storyProteinEaten}',
                  style: AppStoryTypography.dayWords.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
