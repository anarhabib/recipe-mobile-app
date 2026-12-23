import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/own_recipes/domain/entities/own_step.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_layout.dart';

/// One step of the recipe: its number, text and timer. A tap changes it,
/// and the handle at the end drags it to another place.
class OwnStepRow extends StatelessWidget {
  const new({
    required this.step,
    required this.index,
    required this.onTap,
    super.key,
  });

  final OwnStep step;

  /// Its place in the list, from 0.
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final minutes = step.timerMinutes;

    return GlassSurface(
      borderRadius: OwnRecipeLayout.stepRadius,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Expanded(
            child: Pressable(
              onTap: onTap,
              child: Padding(
                padding: const .fromLTRB(
                  OwnRecipeLayout.stepInset,
                  OwnRecipeLayout.stepInset,
                  0,
                  OwnRecipeLayout.stepInset,
                ),
                child: Row(
                  crossAxisAlignment: .start,
                  spacing: AppSpacing.gap12,
                  children: [
                    _Number(index + 1),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: AppSpacing.gap6,
                        children: [
                          Container(
                            // One line stands level with the number.
                            constraints: const BoxConstraints(
                              minHeight: OwnRecipeLayout.stepNumber,
                            ),
                            alignment: .centerLeft,
                            child: Text(step.text, style: AppTypography.label),
                          ),
                          if (minutes != null)
                            _Timer(texts.ownRecipeStepTimer(minutes)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ReorderableDragStartListener(
            index: index,
            child: Semantics(
              container: true,
              label: texts.ownRecipeMoveStep,
              child: SizedBox.square(
                dimension: AppSpacing.tapTarget,
                child: Icon(
                  Icons.drag_handle_rounded,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const new(this.number);

  final int number;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      constraints: const BoxConstraints(
        minWidth: OwnRecipeLayout.stepNumber,
        minHeight: OwnRecipeLayout.stepNumber,
      ),
      alignment: .center,
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        borderRadius: AppRadii.pill,
      ),
      child: Text(
        '$number',
        style: AppTypography.captionStrong.copyWith(
          color: colors.onInverseSurface,
        ),
      ),
    );
  }
}

/// The step's timer in a small white pill.
class _Timer extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: OwnRecipeLayout.timerHeight),
      padding: const .symmetric(horizontal: AppSpacing.gap10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadii.pill,
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          const Icon(Icons.schedule_rounded, size: OwnRecipeLayout.timerIcon),
          Text(text, style: AppTypography.captionStrong),
        ],
      ),
    );
  }
}
