import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/cooking/domain/cooking_session.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

/// Every step of the recipe with its minutes, the current one in light
/// olive. A tap goes to that step.
class CookStepList extends StatelessWidget {
  const new({
    required this.session,
    required this.languageCode,
    required this.onPicked,
    super.key,
  });

  final CookingSession session;
  final String languageCode;

  /// Gets the step's index, which counts from 0.
  final ValueChanged<int> onPicked;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.onDark.withValues(alpha: CookLayout.listFill),
        borderRadius: CookLayout.listRadius,
      ),
      child: Padding(
        padding: const .all(CookLayout.listInset),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            for (final (index, step) in session.recipe.steps.indexed)
              _StepRow(
                step: step,
                title: step.headline.resolve(languageCode),
                isCurrent: index == session.stepIndex,
                onTap: () => onPicked(index),
              ),
          ],
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const new({
    required this.step,
    required this.title,
    required this.isCurrent,
    required this.onTap,
  });

  final RecipeStep step;
  final String title;
  final bool isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isCurrent ? AppColors.ink : AppColors.onDark;
    final olive = AppPalette.of(context).oliveLight;
    final minutes = step.timer?.inMinutes;
    final time = minutes == null
        ? null
        : AppLocalizations.of(context).cookMinutes(minutes);

    return Semantics(
      button: true,
      selected: isCurrent,
      label: ['${step.stepNumber}', title, ?time].join(', '),
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: ReducedMotion.duration(context, AppDurations.navFill),
          curve: AppCurves.smoothOut,
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(horizontal: AppSpacing.gap14),
          decoration: BoxDecoration(
            color: olive.withValues(alpha: isCurrent ? 1 : 0),
            borderRadius: CookLayout.listRowRadius,
          ),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              Text(
                '${step.stepNumber}',
                style: AppTypography.labelStrong.copyWith(color: color),
              ),
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.label.copyWith(color: color),
                ),
              ),
              if (time != null)
                Text(
                  time,
                  style: AppTypography.captionSmall.copyWith(color: color),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
