import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/amount_stepper.dart';
import 'package:mise/core/widgets/numbers_card.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/food_ai/domain/services/portion_steps.dart';
import 'package:mise/features/food_ai/presentation/widgets/quiet_button.dart';
import 'package:mise/features/food_ai/presentation/widgets/quiet_note.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// "Is this shah plov?": the user says how much of it they ate. The numbers
/// are the recipe's own.
/// Design: `design/screens/AiPhoto.dc.html`, screen 4.
class PlateDish extends StatefulWidget {
  const new({
    required this.recipe,
    required this.portion,
    required this.languageCode,
    required this.onLog,
    required this.onOther,
    super.key,
  });

  final Recipe recipe;

  /// What the AI judged, in servings.
  final double portion;
  final String languageCode;
  final ValueChanged<double> onLog;

  /// It is another dish.
  final VoidCallback onOther;

  @override
  State<PlateDish> createState() => _PlateDishState();
}

class _PlateDishState extends State<PlateDish> {
  late double _portion = widget.portion;
  var _rose = true;

  void _setPortion(double portion) {
    setState(() {
      _rose = portion > _portion;
      _portion = portion;
    });
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final languageCode = widget.languageCode;
    final shown = NumberFormat.decimalPattern(languageCode).format(_portion);
    final perServing = NutritionCalculator.perServing(widget.recipe);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 1,
          child: TwoLineTitle(
            light: texts.plateDishLight,
            bold: texts.plateDishBold(
              widget.recipe.title.resolve(languageCode),
            ),
          ),
        ),
        RiseIn(
          order: 2,
          child: NumbersCard(
            nutrition: NutritionCalculator.scaled(perServing, _portion),
            isApproximate: true,
            caption: texts.plateDishKcal(shown),
            languageCode: languageCode,
          ),
        ),
        RiseIn(order: 3, child: _portionRow(texts, shown)),
        RiseIn(
          order: 4,
          child: WideButton(
            label: texts.ownMealLog,
            onTap: () => widget.onLog(_portion),
          ),
        ),
        QuietButton(label: texts.plateDishOther, onTap: widget.onOther),
      ],
    );
  }

  Widget _portionRow(AppLocalizations texts, String shown) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(texts.platePortion, style: AppTypography.labelStrong),
              QuietNote(texts.platePortionNote),
            ],
          ),
        ),
        AmountStepper(
          amount: shown,
          unit: texts.ownMealServingsUnit(_portion.ceil()),
          rose: _rose,
          lessLabel: texts.platePortionLess,
          moreLabel: texts.platePortionMore,
          onLess: PortionSteps.canLess(_portion)
              ? () => _setPortion(PortionSteps.less(_portion))
              : null,
          onMore: PortionSteps.canMore(_portion)
              ? () => _setPortion(PortionSteps.more(_portion))
              : null,
        ),
      ],
    );
  }
}
