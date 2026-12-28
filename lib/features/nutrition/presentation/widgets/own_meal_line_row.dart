import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/ingredient_tile.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';

/// One ingredient of the meal: its icon, its name and its amount in a
/// pill. A tap changes the amount.
class OwnMealLineRow extends StatelessWidget {
  const new({
    required this.line,
    required this.languageCode,
    required this.onTap,
    this.onSwap,
    super.key,
  });

  final RecipeIngredient line;
  final String languageCode;
  final VoidCallback onTap;

  /// Puts another ingredient in this one's place.
  final VoidCallback? onSwap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final ingredient = line.ingredient;
    final name = ingredient.name.resolve(languageCode);
    final amount = RecipeLabels.amount(texts, ingredient.unit, line.amount);

    return GlassSurface(
      borderRadius: OwnMealLayout.rowRadius,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Pressable(
        onTap: onTap,
        semanticLabel: texts.ownMealChangeAmount(name, amount),
        child: Padding(
          padding: const .fromLTRB(
            OwnMealLayout.rowInset,
            OwnMealLayout.rowInset,
            OwnMealLayout.rowEnd,
            OwnMealLayout.rowInset,
          ),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              IngredientTile(
                icon: ingredient.icon,
                color: Color(ingredient.color),
              ),
              Expanded(child: _NameAndCalories(line, languageCode)),
              _AmountPill(amount: amount),
              if (onSwap != null)
                Pressable(
                  onTap: () => onSwap?.call(),
                  semanticLabel: texts.ownMealSwapIngredient(name),
                  child: const SizedBox.square(
                    dimension: OwnMealLayout.tile,
                    child: Icon(Icons.swap_horiz_rounded),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The amount in a small white pill.
class _AmountPill extends StatelessWidget {
  const new({required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(
        horizontal: AppSpacing.gap12,
        vertical: AppSpacing.gap6,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadii.pill,
      ),
      child: Text(amount, style: AppTypography.label),
    );
  }
}

/// The ingredient's name with the calories of this amount under it.
class _NameAndCalories extends StatelessWidget {
  const new(this.line, this.languageCode);

  final RecipeIngredient line;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final name = line.ingredient.name.resolve(languageCode);
    final kcal = NutritionCalculator.perServingOf([
      line,
    ], servings: 1).calories.round();
    final isApproximate = line.ingredient.isApproximate;

    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      children: [
        Text(
          isApproximate ? texts.ownMealApproxName(name) : name,
          style: AppTypography.labelStrong,
        ),
        Text(
          isApproximate ? texts.diaryKcalApprox(kcal) : texts.diaryKcal(kcal),
          style: AppTypography.caption.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
