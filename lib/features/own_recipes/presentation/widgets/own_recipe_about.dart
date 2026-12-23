import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/recipe_labels.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/amount_stepper.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';
import 'package:mise/features/own_recipes/presentation/widgets/titled_pills.dart';
import 'package:mise/features/recipes/domain/entities/difficulty.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/other_kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe_category.dart';

/// What kind of dish it is: its kitchen, kind, difficulty and time.
class OwnRecipeAbout extends StatefulWidget {
  const new({
    required this.recipe,
    required this.kitchens,
    required this.languageCode,
    required this.onChanged,
    super.key,
  });

  final OwnRecipe recipe;

  /// The app's kitchens. "Other" comes after them.
  final List<Kitchen> kitchens;
  final String languageCode;
  final ValueChanged<OwnRecipe> onChanged;

  @override
  State<OwnRecipeAbout> createState() => _OwnRecipeAboutState();
}

class _OwnRecipeAboutState extends State<OwnRecipeAbout> {
  var _minutesRose = true;

  void _changeMinutes({required bool isMore}) {
    final recipe = widget.recipe;
    setState(() => _minutesRose = isMore);
    widget.onChanged(
      recipe.copyWith(
        timeMinutes: OwnRecipeEdits.nextMinutes(
          recipe.timeMinutes,
          isMore: isMore,
        ),
      ),
    );
  }

  /// Picking the chosen kind again takes it away.
  void _pickCategory(RecipeCategory category) {
    final recipe = widget.recipe;
    final isSame = recipe.category == category;
    widget.onChanged(recipe.copyWith(category: isSame ? null : category));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final recipe = widget.recipe;
    final otherId = OtherKitchen.kitchen.id;
    final nameById = {
      for (final kitchen in widget.kitchens)
        kitchen.id: kitchen.shortName.resolve(widget.languageCode),
      otherId: texts.ownRecipeKitchenOther,
    };

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        TitledPills(
          title: texts.ownRecipeKitchen,
          values: [...nameById.keys],
          nameOf: (id) => nameById[id] ?? '',
          selected: recipe.kitchenId,
          onSelected: (id) => widget.onChanged(recipe.copyWith(kitchenId: id)),
        ),
        TitledPills(
          title: texts.ownRecipeCategory,
          note: texts.ownRecipeOptional,
          values: RecipeCategory.values,
          nameOf: (category) => RecipeLabels.recipeCategory(texts, category),
          selected: recipe.category,
          onSelected: _pickCategory,
        ),
        TitledPills(
          title: texts.ownRecipeDifficulty,
          values: Difficulty.values,
          nameOf: (difficulty) => RecipeLabels.difficulty(texts, difficulty),
          selected: recipe.difficulty,
          onSelected: (difficulty) =>
              widget.onChanged(recipe.copyWith(difficulty: difficulty)),
        ),
        _Time(
          minutes: recipe.timeMinutes,
          rose: _minutesRose,
          onChange: _changeMinutes,
        ),
      ],
    );
  }
}

class _Time extends StatelessWidget {
  const new({
    required this.minutes,
    required this.rose,
    required this.onChange,
  });

  final int minutes;
  final bool rose;
  final void Function({required bool isMore}) onChange;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Text(texts.ownRecipeTime, style: AppTypography.labelStrong),
        ),
        AmountStepper(
          amount: '$minutes',
          unit: texts.ownRecipeMinutes,
          rose: rose,
          amountWidth: OwnRecipeLayout.minutesWidth,
          lessLabel: texts.ownRecipeTimeLess,
          moreLabel: texts.ownRecipeTimeMore,
          onLess: minutes > OwnRecipeEdits.minMinutes
              ? () => onChange(isMore: false)
              : null,
          onMore: minutes < OwnRecipeEdits.maxMinutes
              ? () => onChange(isMore: true)
              : null,
        ),
      ],
    );
  }
}
