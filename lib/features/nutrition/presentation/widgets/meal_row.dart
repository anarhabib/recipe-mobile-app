import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/remove_button.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/domain/entities/meal_slot.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_photo.dart';

/// One meal of the day: the dish's photo, when it was eaten, its name and
/// its calories, with a cross to take it out.
class MealRow extends StatelessWidget {
  const new({
    required this.meal,
    required this.languageCode,
    required this.onRemove,
    super.key,
  });

  final DiaryMeal meal;
  final String languageCode;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final dish = meal.recipe.title.resolve(languageCode);

    return GlassSurface(
      borderRadius: DiaryLayout.mealRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // See WeekStrip: no blur on the smooth gradient.
      blurred: false,
      child: Row(
        children: [
          Expanded(
            child: _Content(meal: meal, dish: dish),
          ),
          RemoveButton(
            semanticLabel: AppLocalizations.of(context).diaryRemoveMeal(dish),
            onTap: onRemove,
          ),
        ],
      ),
    );
  }
}

/// Everything before the cross. Screen readers hear it as one text.
class _Content extends StatelessWidget {
  const new({required this.meal, required this.dish});

  final DiaryMeal meal;
  final String dish;

  @override
  Widget build(BuildContext context) {
    final calories = meal.nutrition.calories.round();

    return MergeSemantics(
      child: Padding(
        // The cross has its own space at the end.
        padding: const .fromLTRB(
          DiaryLayout.mealInset,
          DiaryLayout.mealInset,
          0,
          DiaryLayout.mealInset,
        ),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            MealPhoto(recipe: meal.recipe),
            Expanded(
              child: _Names(slot: meal.log.slot, dish: dish),
            ),
            Text(
              AppLocalizations.of(context).diaryKcal(calories),
              style: AppTypography.labelStrong,
            ),
          ],
        ),
      ),
    );
  }
}

/// The meal of the day over the dish's name.
class _Names extends StatelessWidget {
  const new({required this.slot, required this.dish});

  final MealSlot slot;
  final String dish;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final slotName = switch (slot) {
      .breakfast => texts.mealBreakfast,
      .lunch => texts.mealLunch,
      .dinner => texts.mealDinner,
      .snack => texts.mealSnack,
    };

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          slotName,
          style: AppTypography.micro.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(dish, style: AppTypography.labelStrong),
      ],
    );
  }
}
