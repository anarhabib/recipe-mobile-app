import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_chip.dart';

/// What to do in this step: its label, title, text and ingredients.
class CookStepText extends StatelessWidget {
  const new({required this.session, required this.languageCode, super.key});

  final CookingSession session;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final step = session.step;
    final ingredients = session.stepIngredients;
    final white = Theme.of(context).colorScheme.onInverseSurface;

    return Column(
      crossAxisAlignment: .start,
      children: [
        _StepTag(number: step.stepNumber, tag: step.tag.resolve(languageCode)),
        const SizedBox(height: AppSpacing.gap12),
        Semantics(
          header: true,
          child: Text(
            step.headline.resolve(languageCode),
            style:
                (step.title.az.isEmpty
                        ? AppTypography.h2
                        : AppTypography.stepTitle)
                    .copyWith(color: white),
          ),
        ),
        // An own recipe's step has only its text, which stands above.
        if (step.headline != step.text) ...[
          const SizedBox(height: AppSpacing.gap10),
          Text(
            step.text.resolve(languageCode),
            style: AppTypography.body.copyWith(color: AppColors.softOnDark),
          ),
        ],
        if (ingredients.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.gap14),
          Wrap(
            spacing: AppSpacing.gap8,
            runSpacing: AppSpacing.gap8,
            children: [
              for (final (index, ingredient) in ingredients.indexed)
                CookChip(
                  name: ingredient.name.resolve(languageCode),
                  icon: ingredient.icon,
                  index: index,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The light olive pill over the title, such as "Addım 1 · Hazırlıq".
class _StepTag extends StatelessWidget {
  const new({required this.number, required this.tag});

  final int number;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.of(context).oliveLight,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap12,
          vertical: AppSpacing.gap6,
        ),
        child: Text(
          tag.isEmpty
              ? AppLocalizations.of(context).ownRecipeStepNumber(number)
              : AppLocalizations.of(context).cookStepTag(number, tag),
          style: AppTypography.captionSmallStrong.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
