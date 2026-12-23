import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';
import 'package:nush/features/recipes/domain/services/goal_fit.dart';

/// Over the "For my goals" deck: the kilocalories and protein left today.
/// Takes no place while that is unknown or the day is as good as done.
class GoalsLeftNote extends StatelessWidget {
  const new({required this.left, super.key});

  final Nutrition? left;

  @override
  Widget build(BuildContext context) {
    final left = this.left;
    if (left == null || left.calories < GoalFit.minCaloriesLeft) {
      return const SizedBox.shrink();
    }

    final text = AppLocalizations.of(context)
        .goalsLeft(left.calories.round(), left.protein.round());

    return Padding(
      padding: const .only(bottom: AppSpacing.gap12),
      child: BlurSwap(
        alignment: .centerLeft,
        child: Text(
          text,
          key: ValueKey(text),
          style: AppTypography.caption.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
