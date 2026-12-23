import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/meal_slot_names.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/core/widgets/dish_photo.dart';
import 'package:mise/core/widgets/ingredient_tile.dart';
import 'package:mise/core/widgets/own_meal_stand_in.dart';
import 'package:mise/features/nutrition/domain/entities/diary_dish.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// The day's meals as round photos, each with its name, its meal of the
/// day and its protein.
class DayStoryMeals extends StatelessWidget {
  const new({required this.meals, required this.languageCode, super.key});

  final List<DiaryMeal> meals;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        for (final meal in meals)
          Expanded(
            child: _Meal(meal: meal, languageCode: languageCode),
          ),
      ],
    );
  }
}

class _Meal extends StatelessWidget {
  const new({required this.meal, required this.languageCode});

  final DiaryMeal meal;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      spacing: StoryLayout.mealGap,
      children: [
        _Photo(dish: meal.dish),
        Text(
          meal.nameIn(languageCode),
          style: AppStoryTypography.mealName,
          textAlign: .center,
          maxLines: StoryLayout.mealLines,
          overflow: .ellipsis,
        ),
        // "Səhər yeməyi · 15 q" is a little wider than its third.
        FittedBox(
          fit: .scaleDown,
          child: Text(
            texts.storyMeal(
              mealSlotName(texts, meal.log.slot),
              meal.nutrition.protein.round(),
            ),
            style: AppStoryTypography.stickerLabel.copyWith(
              color: AppColors.onDark.withValues(alpha: StoryLayout.softAlpha),
            ),
          ),
        ),
      ],
    );
  }
}

/// A round photo in a white ring. An own meal or a food has no photo.
class _Photo extends StatelessWidget {
  const new({required this.dish});

  final DiaryDish dish;

  // Most photos are wider than tall, so more than the circle's own width
  // must be decoded to stay sharp in the saved picture.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    const size = StoryLayout.mealPhoto;
    const pixels = size * _photoShape * StoryLayout.pixelRatio;

    return Container(
      width: size,
      height: size,
      padding: const .all(StoryLayout.mealRing),
      decoration: const BoxDecoration(color: AppColors.onDark, shape: .circle),
      child: ClipOval(
        child: switch (dish) {
          RecipeDiaryDish(:final recipe) => DishPhoto(
            recipe: recipe,
            decodeWidth: pixels.round(),
          ),
          OwnDiaryDish(:final summary) => OwnMealStandIn(summary: summary),
          FoodDiaryDish(:final ingredient) => IngredientTile(
            icon: ingredient.icon,
            color: Color(ingredient.color),
            dimension: size,
            isRound: true,
          ),
        },
      ),
    );
  }
}
