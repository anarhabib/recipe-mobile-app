import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/own_meal_stand_in.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/step_button.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// One saved own meal on the Add sheet. A tap opens it, + writes down one
/// serving now.
class OwnMealPickRow extends StatelessWidget {
  const new({
    required this.summary,
    required this.onOpen,
    required this.onLog,
    super.key,
  });

  final OwnMealSummary summary;
  final VoidCallback onOpen;
  final VoidCallback onLog;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final name = summary.meal.name;

    return GlassSurface(
      borderRadius: OwnMealLayout.rowRadius,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .only(left: OwnMealLayout.rowInset),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(
              child: Pressable(
                onTap: onOpen,
                child: Padding(
                  padding: const .symmetric(vertical: OwnMealLayout.rowInset),
                  child: _Info(summary: summary),
                ),
              ),
            ),
            StepButton(
              icon: Icons.add_rounded,
              label: texts.ownMealLogOne(name),
              onTap: onLog,
              fill: colors.surface,
              iconColor: colors.onSurface,
            ),
          ],
        ),
      ),
    );
  }
}

/// The meal's colors, its name and one serving's calories.
class _Info extends StatelessWidget {
  const new({required this.summary});

  final OwnMealSummary summary;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final calories = summary.perServing.calories.round();

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        ClipRRect(
          borderRadius: OwnMealLayout.tileRadius,
          child: SizedBox.square(
            dimension: OwnMealLayout.tile,
            child: OwnMealStandIn(summary: summary),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(summary.meal.name, style: AppTypography.labelStrong),
              Text(
                summary.isApproximate
                    ? texts.ownMealPerServingApprox(calories)
                    : texts.ownMealPerServing(calories),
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
