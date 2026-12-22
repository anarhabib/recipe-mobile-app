import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/widgets/story_divider.dart';
import 'package:mise/features/stories/presentation/widgets/story_glass.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// Time, calories per serving and protein, in one dark glass pill.
class StoryStats extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final CookedStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final number = NumberFormat.decimalPattern(languageCode);
    const divider = StoryDivider(
      height: StoryLayout.statDividerHeight,
      alpha: StoryLayout.statDividerAlpha,
    );

    return StoryGlass(
      height: StoryLayout.statsHeight,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap6),
        child: Row(
          mainAxisSize: .min,
          children: [
            _Stat(number.format(story.minutes), texts.storyMinutes),
            divider,
            _Stat(number.format(story.calories), texts.storyKcalPerServing),
            divider,
            _Stat(texts.gramsShort(story.protein), texts.storyProtein),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const new(this.value, this.unit);

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.gap12),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Text(value, style: AppStoryTypography.statNumber),
          Text(
            unit,
            style: AppStoryTypography.statUnit.copyWith(
              color: AppColors.onDark.withValues(alpha: StoryLayout.unitAlpha),
            ),
          ),
        ],
      ),
    );
  }
}
