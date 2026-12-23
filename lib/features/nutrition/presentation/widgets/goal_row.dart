import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/amount_stepper.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/nutrition/presentation/nutrient_names.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_card.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_layout.dart';

/// One goal on a glass row: the nutrient's name and − goal +.
class GoalRow extends StatefulWidget {
  const new({
    required this.nutrient,
    required this.goal,
    required this.languageCode,
    required this.onLess,
    required this.onMore,
    super.key,
  });

  final Nutrient nutrient;
  final int goal;
  final String languageCode;

  /// Null when the goal can't go further.
  final VoidCallback? onLess;
  final VoidCallback? onMore;

  @override
  State<GoalRow> createState() => _GoalRowState();
}

class _GoalRowState extends State<GoalRow> {
  /// Whether the last change went up, also when it came from the calories.
  var _rose = true;

  @override
  void didUpdateWidget(GoalRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.goal != oldWidget.goal) _rose = widget.goal > oldWidget.goal;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final number = NumberFormat.decimalPattern(widget.languageCode);
    final name = nutrientName(widget.nutrient, texts);
    final isCalories = widget.nutrient == Nutrient.calories;

    return GoalsCard(
      padding: GoalsLayout.rowPadding,
      child: Row(
        spacing: AppSpacing.gap8,
        children: [
          Expanded(child: Text(name, style: AppTypography.titleSmall)),
          AmountStepper(
            amount: number.format(widget.goal),
            unit: isCalories ? texts.kcalUnit : texts.gramsUnit,
            rose: _rose,
            lessLabel: texts.goalLess(name),
            moreLabel: texts.goalMore(name),
            onLess: widget.onLess,
            onMore: widget.onMore,
            amountWidth: GoalsLayout.amountWidth,
          ),
        ],
      ),
    );
  }
}
