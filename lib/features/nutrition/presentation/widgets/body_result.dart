import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/features/nutrition/domain/entities/body_profile.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/nutrition/domain/entities/weight_aim.dart';
import 'package:nush/features/nutrition/domain/services/goal_calculator.dart';
import 'package:nush/features/nutrition/presentation/nutrient_names.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_card.dart';

/// What the answers give: the day's calories, what they are made from and
/// the other goals. It changes live with the answers.
class BodyResult extends StatelessWidget {
  const new({required this.body, super.key});

  final BodyProfile body;

  static final int _step = Nutrient.calories.step;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final aim = GoalCalculator.aimFor(body);
    final goals = GoalCalculator.goalsFor(body);
    final calories = texts.bodyResult(goals.of(Nutrient.calories));
    final maintenance = GoalCalculator.maintenanceCalories(body);
    final others = Nutrient.values.skip(1).map((nutrient) {
      final name = nutrientName(nutrient, texts);

      return '$name ${texts.gramsShort(goals.of(nutrient))}';
    });

    return GoalsCard(
      padding: const .all(AppSpacing.gap18),
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap6,
        children: [
          _Line(calories, style: AppTypography.cardTitle),
          _Line(others.join(' · '), style: AppTypography.labelStrong),
          // Keeping the weight is the goal itself then.
          if (aim != WeightAim.keep)
            _Line(
              // Not more exact than the formula is.
              texts.bodyMaintenance((maintenance / _step).round() * _step),
              style: AppTypography.caption,
            ),
          if (aim != body.aim)
            Text(texts.bodyUnderweight, style: AppTypography.captionStrong),
        ],
      ),
    );
  }
}

/// A line that blurs into its new numbers.
class _Line extends StatelessWidget {
  const new(this.text, {required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return BlurSwap(
      alignment: .centerLeft,
      child: Text(text, key: ValueKey(text), style: style),
    );
  }
}
