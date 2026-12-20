import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/amount_stepper.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/ingredient_tile.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_button.dart';
import 'package:mise/features/nutrition/presentation/widgets/light_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/sheet_grab.dart';
import 'package:mise/features/nutrition/presentation/widgets/unit_word.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/ingredient_unit.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// Asks how much of [ingredient] goes into the meal, starting at [amount],
/// in the ingredient's own unit (`design/screens/OwnMeal.dc.html`, screen
/// 4). Gives the amount, or null when the sheet was closed.
Future<double?> showAmountSheet(
  BuildContext context, {
  required Ingredient ingredient,
  required double amount,
  required String languageCode,
}) {
  return showLightSheet<double>(
    context,
    AmountSheet(
      ingredient: ingredient,
      amount: amount,
      languageCode: languageCode,
    ),
  );
}

class AmountSheet extends StatefulWidget {
  const new({
    required this.ingredient,
    required this.amount,
    required this.languageCode,
    super.key,
  });

  final Ingredient ingredient;
  final double amount;
  final String languageCode;

  @override
  State<AmountSheet> createState() => _AmountSheetState();
}

class _AmountSheetState extends State<AmountSheet> {
  late double _amount = widget.amount;
  var _rose = true;

  IngredientUnit get _unit => widget.ingredient.unit;

  void _change(double by) {
    setState(() {
      _rose = by > 0;
      _amount = OwnMealEdits.clampAmount(_unit, _amount + by);
    });
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final step = OwnMealEdits.step(_unit);
    final bottom = MediaQuery.paddingOf(context).bottom;
    final format = NumberFormat.decimalPattern(widget.languageCode);

    return Padding(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap18,
        children: [
          const SheetGrab(),
          _Heading(
            ingredient: widget.ingredient,
            languageCode: widget.languageCode,
          ),
          Center(
            child: AmountStepper(
              amount: format.format(_amount),
              unit: unitWord(texts, _unit),
              rose: _rose,
              amountWidth: OwnMealLayout.amountWidth,
              lessLabel: texts.ownMealAmountLess,
              moreLabel: texts.ownMealAmountMore,
              onLess: _amount > OwnMealEdits.minAmount(_unit)
                  ? () => _change(-step)
                  : null,
              onMore: _amount < OwnMealEdits.maxAmount(_unit)
                  ? () => _change(step)
                  : null,
            ),
          ),
          _Numbers(ingredient: widget.ingredient, amount: _amount),
          GoalsButton(
            label: texts.ownMealAmountDone,
            onTap: () => Navigator.of(context).pop(_amount),
          ),
        ],
      ),
    );
  }
}

/// The ingredient's icon and name, and how much one piece weighs.
class _Heading extends StatelessWidget {
  const new({required this.ingredient, required this.languageCode});

  final Ingredient ingredient;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final grams = ingredient.gramsPerUnit.round();
    final isGrams = ingredient.unit == IngredientUnit.gram;

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        IngredientTile(icon: ingredient.icon, color: Color(ingredient.color)),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                ingredient.name.resolve(languageCode),
                style: AppTypography.h2,
              ),
              if (!isGrams)
                Text(
                  texts.ownMealUnitWeighs(
                    unitWord(texts, ingredient.unit),
                    grams,
                  ),
                  style: AppTypography.caption.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// What [amount] of the ingredient has, changing with a short blur.
class _Numbers extends StatelessWidget {
  const new({required this.ingredient, required this.amount});

  final Ingredient ingredient;
  final double amount;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final eaten = NutritionCalculator.perServingOf([
      RecipeIngredient(ingredient: ingredient, amount: amount),
    ], servings: 1);
    final line = texts.ownMealAmountNumbers(
      eaten.calories.round(),
      eaten.protein.round(),
      eaten.carbs.round(),
      eaten.fat.round(),
    );
    final text = ingredient.isApproximate ? texts.approxBefore(line) : line;

    return BlurSwap(
      child: Text(
        text,
        key: ValueKey(text),
        textAlign: .center,
        style: AppTypography.labelStrong,
      ),
    );
  }
}
