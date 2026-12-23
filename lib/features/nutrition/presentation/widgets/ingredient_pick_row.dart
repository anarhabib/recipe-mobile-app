import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/ingredient_tile.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// One search result: the ingredient's icon, name and calories in 100 g.
class IngredientPickRow extends StatelessWidget {
  const new({
    required this.ingredient,
    required this.languageCode,
    required this.onTap,
    super.key,
  });

  final Ingredient ingredient;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final calories = ingredient.nutritionPer100g.calories.round();

    return Padding(
      padding: const .only(bottom: AppSpacing.gap6),
      child: Pressable(
        onTap: onTap,
        child: Container(
          padding: const .fromLTRB(
            OwnMealLayout.rowInset,
            OwnMealLayout.rowInset,
            OwnMealLayout.rowEnd,
            OwnMealLayout.rowInset,
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: OwnMealLayout.rowRadius,
          ),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              IngredientTile(
                icon: ingredient.icon,
                color: Color(ingredient.color),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      ingredient.name.resolve(languageCode),
                      style: AppTypography.labelStrong,
                    ),
                    Text(
                      ingredient.isApproximate
                          ? texts.ownMealPer100gApprox(calories)
                          : texts.ownMealPer100g(calories),
                      style: AppTypography.caption.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
