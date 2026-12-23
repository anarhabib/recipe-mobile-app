import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/meal_slot_names.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/nutrition/domain/entities/diary_dish.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_photo.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_servings_text.dart';
import 'package:mise/features/nutrition/presentation/widgets/unit_word.dart';

/// One meal of the day: the dish's photo, when it was eaten, its name and
/// its calories. A tap opens the recipe or the own meal.
class MealRow extends StatelessWidget {
  const new({
    required this.meal,
    required this.languageCode,
    required this.onOpen,
    this.isPlanned = false,
    this.trailing,
    super.key,
  });

  final DiaryMeal meal;
  final String languageCode;
  final VoidCallback onOpen;

  /// A planned meal says so above its name.
  final bool isPlanned;

  /// A button at the end, outside the row's own tap, such as "Ate it".
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: DiaryLayout.mealRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // See WeekStrip: no blur on the smooth gradient.
      blurred: false,
      child: Row(
        children: [
          Expanded(
            child: MergeSemantics(
              child: Pressable(
                onTap: onOpen,
                pressedScale: DiaryLayout.mealPressedScale,
                child: _Content(
                  meal: meal,
                  languageCode: languageCode,
                  isPlanned: isPlanned,
                ),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Everything in the row. Screen readers hear it as one text.
class _Content extends StatelessWidget {
  const new({
    required this.meal,
    required this.languageCode,
    required this.isPlanned,
  });

  final DiaryMeal meal;
  final String languageCode;
  final bool isPlanned;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final calories = meal.nutrition.calories.round();

    return Padding(
      padding: const .fromLTRB(
        DiaryLayout.mealInset,
        DiaryLayout.mealInset,
        DiaryLayout.mealEnd,
        DiaryLayout.mealInset,
      ),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          MealPhoto(dish: meal.dish),
          Expanded(
            child: _Names(
              meal: meal,
              languageCode: languageCode,
              isPlanned: isPlanned,
            ),
          ),
          Text(
            meal.isApproximate
                ? texts.diaryKcalApprox(calories)
                : texts.diaryKcal(calories),
            style: AppTypography.labelStrong,
          ),
        ],
      ),
    );
  }
}

/// The meal of the day over the dish's name. A planned or own meal says
/// so.
class _Names extends StatelessWidget {
  const new({
    required this.meal,
    required this.languageCode,
    required this.isPlanned,
  });

  final DiaryMeal meal;
  final String languageCode;
  final bool isPlanned;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final slotName = mealSlotName(texts, meal.log.slot);
    final servings = meal.log.servings;
    final when = switch ((isPlanned, meal.dish is OwnDiaryDish)) {
      (true, _) => texts.diaryPlanSlot(slotName),
      (false, true) => texts.diaryOwnSlot(slotName),
      (false, false) => slotName,
    };

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          switch (meal.dish) {
            // A food always says how much of it.
            FoodDiaryDish(:final ingredient) =>
              '$when · ${NumberFormat('0.#', languageCode).format(servings)} '
                  '${unitWord(texts, ingredient.unit)}',
            // One serving is the usual, so only another amount is named.
            _ when servings == 1 => when,
            _ => '$when · ${mealServingsText(texts, servings, languageCode)}',
          },
          style: AppTypography.micro.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(meal.nameIn(languageCode), style: AppTypography.labelStrong),
      ],
    );
  }
}
