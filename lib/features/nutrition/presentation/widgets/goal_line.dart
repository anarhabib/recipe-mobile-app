import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// What one ring means: a dot in its color, the nutrient's name, and the
/// [amount] eaten next to the day's goal.
class GoalLine extends StatelessWidget {
  const new({
    required this.name,
    required this.amount,
    required this.goal,
    required this.color,
    super.key,
  });

  final String name;

  /// Already formatted, such as `72%` or `55 q`.
  final String amount;
  final int goal;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const light = AppColors.onDark;
    final quiet = AppTypography.captionSmall.copyWith(
      color: light.withValues(alpha: DiaryLayout.goalAlpha),
    );

    return Semantics(
      label: texts.diaryGoalLabel(name, amount, goal),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            spacing: AppSpacing.gap6,
            children: [
              Container(
                width: DiaryLayout.goalDot,
                height: DiaryLayout.goalDot,
                decoration: BoxDecoration(color: color, shape: .circle),
              ),
              // On an open foldable the column is narrow, and a long name
              // shrinks a little instead of breaking inside the word.
              Expanded(
                child: FittedBox(
                  fit: .scaleDown,
                  alignment: .centerLeft,
                  child: Text(name, style: quiet),
                ),
              ),
            ],
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$amount ',
                  style: AppTypography.amount.copyWith(color: light),
                ),
                TextSpan(text: texts.diaryOfGoal(goal), style: quiet),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
