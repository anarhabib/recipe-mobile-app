import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/ingredient_tile.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_note.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// One ingredient of an idea and its amount. One that isn't at home says so.
class IdeaLineRow extends StatelessWidget {
  const new({
    required this.line,
    required this.isAtHome,
    required this.languageCode,
    super.key,
  });

  final RecipeIngredient line;
  final bool isAtHome;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final ingredient = line.ingredient;
    final name = ingredient.name.resolve(languageCode);

    return MergeSemantics(
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          IngredientTile(icon: ingredient.icon, color: Color(ingredient.color)),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  ingredient.isApproximate
                      ? texts.ownMealApproxName(name)
                      : name,
                  style: AppTypography.labelStrong,
                ),
                if (!isAtHome) QuietNote(texts.ideaToBuy),
              ],
            ),
          ),
          Text(
            RecipeLabels.amount(texts, ingredient.unit, line.amount),
            style: AppTypography.label,
          ),
        ],
      ),
    );
  }
}
