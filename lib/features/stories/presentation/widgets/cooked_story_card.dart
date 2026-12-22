import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/core/widgets/catalog_photo.dart';
import 'package:mise/core/widgets/dish_mesh.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/widgets/story_brand_pill.dart';
import 'package:mise/features/stories/presentation/widgets/story_dish_name.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';
import 'package:mise/features/stories/presentation/widgets/story_shades.dart';
import 'package:mise/features/stories/presentation/widgets/story_stats.dart';

/// The "Bişirdim" story card (`design/screens/StoryCooked.dc.html`): the
/// dish's real photo full size, the brand pill, the date, the kitchen and
/// dish, and the real numbers of one serving.
///
/// Always 360 × 640, whatever the phone: it is saved as a picture.
class CookedStoryCard extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final CookedStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    // A picture: the phone's bigger text setting must not change it.
    return MediaQuery.withNoTextScaling(
      child: DefaultTextStyle(
        style: AppStoryTypography.label.copyWith(color: AppColors.onDark),
        child: SizedBox.fromSize(
          size: StoryLayout.card,
          child: ColoredBox(
            color: AppColors.ink,
            child: Stack(
              fit: .expand,
              children: [
                CatalogPhoto(
                  file: story.photo,
                  size: .full,
                  standIn: ({required isMissing}) => DishMesh(
                    colors: [
                      for (final color in story.plateColors) Color(color),
                    ],
                  ),
                ),
                const StoryShades(),
                const Positioned(
                  top: StoryLayout.pillTop,
                  left: StoryLayout.pillLeft,
                  child: StoryBrandPill(),
                ),
                Positioned(
                  left: StoryLayout.side,
                  right: StoryLayout.side,
                  bottom: StoryLayout.headlineBottom,
                  child: _Headline(story: story, languageCode: languageCode),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const new({required this.story, required this.languageCode});

  final CookedStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final date = DateFormat.MMMMd(languageCode).format(story.day);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        Text(
          texts.storyCookedDate(date),
          style: AppStoryTypography.label.copyWith(
            color: AppColors.onDark.withValues(alpha: StoryLayout.dateAlpha),
          ),
        ),
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              story.kitchen.resolve(languageCode),
              style: AppStoryTypography.kitchen,
            ),
            StoryDishName(story.dish.resolve(languageCode)),
          ],
        ),
        Padding(
          padding: const .only(top: StoryLayout.statsGap),
          child: StoryStats(story: story, languageCode: languageCode),
        ),
      ],
    );
  }
}
