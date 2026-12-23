import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/core/widgets/dish_photo.dart';
import 'package:nush/features/stories/domain/entities/recipe_story.dart';
import 'package:nush/features/stories/presentation/widgets/recipe_story_chips.dart';
import 'package:nush/features/stories/presentation/widgets/story_glass.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The white card with the dish: its photo and numbers, its kitchen, name
/// and first ingredients.
class RecipeStoryPanel extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final RecipeStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(StoryLayout.tryCardInset),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadii.concentric(
          AppRadii.listCard,
          StoryLayout.tryCardInset,
        ),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(child: _Photo(story: story)),
          Padding(
            padding: const .fromLTRB(
              AppSpacing.gap10,
              AppSpacing.gap12,
              AppSpacing.gap10,
              AppSpacing.gap8,
            ),
            child: _About(story: story, languageCode: languageCode),
          ),
        ],
      ),
    );
  }
}

/// The dish's photo with the numbers of one serving on it.
class _Photo extends StatelessWidget {
  const new({required this.story});

  final RecipeStory story;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return ClipRRect(
      borderRadius: AppRadii.listCard,
      child: Stack(
        fit: .expand,
        children: [
          DishPhoto(recipe: story.recipe, size: .full),
          Positioned(
            left: StoryLayout.numbersInset,
            bottom: StoryLayout.numbersInset,
            child: StoryGlass(
              height: StoryLayout.chip,
              child: Padding(
                padding: const .symmetric(horizontal: AppSpacing.gap12),
                child: Center(
                  child: Text(
                    texts.storyRecipeNumbers(story.calories, story.protein),
                    style: AppStoryTypography.mealName.copyWith(
                      color: AppColors.onDark,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Azərbaycan · 120 dəq · Orta", the dish and its first ingredients.
class _About extends StatelessWidget {
  const new({required this.story, required this.languageCode});

  final RecipeStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          texts.recipeMeta(
            story.kitchen.resolve(languageCode),
            story.minutes,
            RecipeLabels.difficulty(texts, story.difficulty),
          ),
          style: AppStoryTypography.stickerNumbers.copyWith(
            color: AppColors.muted,
          ),
        ),
        // A long name gets smaller letters, so it keeps to one line.
        FittedBox(
          fit: .scaleDown,
          child: Text(
            story.dish.resolve(languageCode),
            style: AppStoryTypography.tryDish,
          ),
        ),
        const SizedBox(height: AppSpacing.gap10),
        RecipeStoryChips(story: story, languageCode: languageCode),
      ],
    );
  }
}
