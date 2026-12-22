import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/features/stories/domain/entities/recipe_story.dart';
import 'package:mise/features/stories/presentation/widgets/recipe_story_panel.dart';
import 'package:mise/features/stories/presentation/widgets/story_card_frame.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';
import 'package:mise/features/stories/presentation/widgets/story_wordmark.dart';

/// The "Bunu sınamalısan" story card
/// (`design/screens/StoryRecipeLink.dc.html`): the recipe on a white card
/// over the light mesh. The place under "Open the recipe" stays empty for
/// Instagram's own link sticker.
class RecipeStoryCard extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final RecipeStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return StoryCardFrame(
      background: AppColors.background,
      textColor: AppColors.ink,
      child: MeshBackground(
        child: Stack(
          children: [
            const Positioned(
              top: StoryLayout.topLine,
              left: StoryLayout.wideSide,
              right: StoryLayout.wideSide,
              child: _Headline(),
            ),
            Positioned(
              top: StoryLayout.tryCardTop,
              left: StoryLayout.wideSide,
              right: StoryLayout.wideSide,
              height: StoryLayout.tryCardHeight,
              child: RecipeStoryPanel(story: story, languageCode: languageCode),
            ),
            Positioned(
              top: StoryLayout.openRecipeTop,
              left: StoryLayout.wideSide,
              right: StoryLayout.wideSide,
              child: Text(
                texts.storyOpenRecipe,
                style: AppStoryTypography.label.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: .center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Bunu sınamalısan" in two weights, and the wordmark.
class _Headline extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const style = AppStoryTypography.tryHeadline;

    return Row(
      mainAxisAlignment: .spaceBetween,
      crossAxisAlignment: .end,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(texts.storyTryStart, style: style),
            Text(
              texts.storyTryEnd,
              style: style.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const StoryWordmark(),
      ],
    );
  }
}
