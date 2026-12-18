import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_main_button.dart';

/// Shown when the recipe can't be cooked. A recipe that doesn't exist gets
/// no retry button, because trying again won't help.
class CookError extends StatelessWidget {
  const new({required this.notFound, required this.onRetry, super.key});

  final bool notFound;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
        child: Column(
          mainAxisSize: .min,
          spacing: AppSpacing.gap18,
          children: [
            Text(
              notFound ? texts.recipeNotFound : texts.recipeLoadError,
              textAlign: .center,
              style: AppTypography.body.copyWith(
                color: Theme.of(context).colorScheme.onInverseSurface,
              ),
            ),
            if (!notFound)
              CookMainButton(
                label: texts.retry,
                icon: Icons.refresh_rounded,
                onTap: onRetry,
              ),
          ],
        ),
      ),
    );
  }
}
