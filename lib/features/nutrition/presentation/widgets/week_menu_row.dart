import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/meal_slot_names.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/nutrition/presentation/providers/week_menu_state.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_photo.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_servings_text.dart';
import 'package:mise/features/planner/domain/entities/menu_task.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// One meal of the week menu. A tap opens the recipe, and the button at
/// the end swaps the dish. What the user had planned has no such button.
class WeekMenuRow extends StatelessWidget {
  const new({
    required this.row,
    required this.languageCode,
    required this.onOpen,
    required this.onSwap,
    super.key,
  });

  final MenuRow row;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;
  final ValueChanged<MenuTask> onSwap;

  static const _swapIcon = 20.0;

  @override
  Widget build(BuildContext context) {
    final recipe = row.meal.recipe;
    final task = row.task;
    final content = _Content(row: row, languageCode: languageCode);

    return Row(
      children: [
        Expanded(
          child: MergeSemantics(
            child: recipe == null
                ? content
                : Pressable(
                    onTap: () => onOpen(recipe),
                    pressedScale: DiaryLayout.mealPressedScale,
                    child: content,
                  ),
          ),
        ),
        if (task != null)
          Pressable(
            onTap: () => onSwap(task),
            semanticLabel: AppLocalizations.of(context)
                .weekMenuSwap(row.meal.nameIn(languageCode)),
            child: const SizedBox.square(
              dimension: AppSpacing.tapTarget,
              child: Icon(Icons.sync_rounded, size: _swapIcon),
            ),
          ),
      ],
    );
  }
}

/// The photo, the meal of the day, the dish and how much of it.
class _Content extends StatelessWidget {
  const new({required this.row, required this.languageCode});

  final MenuRow row;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final meal = row.meal;
    final slot = mealSlotName(texts, meal.log.slot);
    final calories = meal.nutrition.calories.round();
    final servings = mealServingsText(texts, meal.log.servings, languageCode);
    final kcal = meal.isApproximate
        ? texts.diaryKcalApprox(calories)
        : texts.diaryKcal(calories);
    final missingCount = row.missingCount;
    final small = AppTypography.captionSmall.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

    return Padding(
      padding: const .all(DiaryLayout.mealInset),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          MealPhoto(dish: meal.dish),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  row.isReady ? texts.weekMenuReady(slot) : slot,
                  style: small,
                ),
                Text(
                  meal.nameIn(languageCode),
                  style: AppTypography.labelStrong,
                ),
                Text('$servings · $kcal', style: small),
                if (missingCount != null)
                  Text(
                    texts.pantryMissing(missingCount),
                    style: AppTypography.captionSmallStrong,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
