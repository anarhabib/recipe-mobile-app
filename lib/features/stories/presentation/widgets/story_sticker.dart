import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/core/widgets/catalog_photo.dart';
import 'package:mise/core/widgets/dish_mesh.dart';
import 'package:mise/core/widgets/nush_logo.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// The small dark glass card on the user's own photo
/// (`design/screens/StoryCookedSticker.dc.html`). Instagram gets it as a
/// sticker, so the user can move it there.
class StorySticker extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final CookedStory story;
  final String languageCode;

  static final BorderRadius _radius = AppRadii.concentric(
    AppRadii.listCardSmall,
    AppSpacing.gap10 + AppGlass.lineWidth,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: StoryLayout.stickerWidth,
      padding: const .all(AppSpacing.gap10),
      decoration: BoxDecoration(
        color: AppGlass.darkCard.withValues(alpha: StoryLayout.stickerAlpha),
        borderRadius: _radius,
        border: Border.all(
          color: AppColors.onDark.withValues(alpha: AppGlass.darkBorder),
        ),
      ),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap10,
        children: [
          _Dish(story: story, name: story.dish.resolve(languageCode)),
          _Numbers(story: story),
        ],
      ),
    );
  }
}

/// The recipe's photo with "Bişirdim" and the dish next to it.
class _Dish extends StatelessWidget {
  const new({required this.story, required this.name});

  final CookedStory story;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        ClipRRect(
          borderRadius: AppRadii.listCardSmall,
          child: SizedBox.square(
            dimension: StoryLayout.stickerPhoto,
            child: CatalogPhoto(
              file: story.photo,
              standIn: ({required isMissing}) => DishMesh(
                colors: [for (final color in story.plateColors) Color(color)],
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                AppLocalizations.of(context).storyCooked,
                style: AppStoryTypography.stickerLabel,
              ),
              Text(name, style: AppStoryTypography.stickerDish),
            ],
          ),
        ),
      ],
    );
  }
}

/// The real numbers of one serving, and the logo at the end.
class _Numbers extends StatelessWidget {
  const new({required this.story});

  final CookedStory story;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.onDark.withValues(alpha: AppGlass.darkHighlight),
          ),
        ),
      ),
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.gap6,
          AppSpacing.gap8,
          AppSpacing.gap6,
          0,
        ),
        child: Row(
          spacing: AppSpacing.gap8,
          children: [
            Expanded(
              child: FittedBox(
                fit: .scaleDown,
                alignment: .centerLeft,
                child: Text(
                  texts.discoverCardMeta(
                    story.calories,
                    story.minutes,
                    story.protein,
                  ),
                  style: AppStoryTypography.stickerNumbers,
                ),
              ),
            ),
            const NushLogo(
              style: AppStoryTypography.stickerLogo,
              dotColor: AppColors.saffron,
            ),
          ],
        ),
      ),
    );
  }
}
