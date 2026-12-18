import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_round_button.dart';

/// Close, the dish's name and the step counter. Close is there even while
/// the recipe loads or when it fails.
class CookTopBar extends StatelessWidget {
  const new({
    required this.session,
    required this.languageCode,
    required this.onClose,
    super.key,
  });

  /// Null until the recipe has loaded.
  final CookingSession? session;
  final String languageCode;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final white = Theme.of(context).colorScheme.onInverseSurface;
    final session = this.session;

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        CookRoundButton(
          icon: Icons.close_rounded,
          iconSize: CookLayout.closeIcon,
          size: AppSpacing.tapTarget,
          label: texts.cookClose,
          onTap: onClose,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                texts.recipeHowToMake,
                style: AppTypography.captionSmall.copyWith(color: white),
              ),
              if (session != null)
                Text(
                  session.recipe.title.resolve(languageCode),
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppTypography.h2.copyWith(color: white),
                ),
            ],
          ),
        ),
        if (session != null) _StepCount(session: session),
      ],
    );
  }
}

class _StepCount extends StatelessWidget {
  const new({required this.session});

  final CookingSession session;

  @override
  Widget build(BuildContext context) {
    // The progress bar already tells screen readers which step this is.
    return ExcludeSemantics(
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        dark: true,
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacing.gap12,
            vertical: AppSpacing.gap8,
          ),
          child: Text(
            AppLocalizations.of(context)
                .cookStepCount(session.stepIndex + 1, session.stepCount),
            style: AppTypography.captionStrong.copyWith(
              color: Theme.of(context).colorScheme.onInverseSurface,
            ),
          ),
        ),
      ),
    );
  }
}
