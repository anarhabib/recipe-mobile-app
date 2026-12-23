import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/core/widgets/nush_logo.dart';
import 'package:nush/features/stories/presentation/widgets/story_divider.dart';
import 'package:nush/features/stories/presentation/widgets/story_glass.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// "nush | Bişirdim" at the top of the card, so the story shows where it
/// came from.
class StoryBrandPill extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StoryGlass(
      height: StoryLayout.pillHeight,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap14),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap8,
          children: [
            const NushLogo(
              style: AppStoryTypography.logo,
              color: AppColors.onDark,
              dotColor: AppColors.saffron,
            ),
            const StoryDivider(
              height: StoryLayout.pillDividerHeight,
              alpha: StoryLayout.dividerAlpha,
            ),
            Text(
              AppLocalizations.of(context).storyCooked,
              style: AppStoryTypography.label,
            ),
          ],
        ),
      ),
    );
  }
}
