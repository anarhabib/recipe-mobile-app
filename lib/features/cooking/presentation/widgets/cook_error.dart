import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_main_button.dart';

/// Shown when the recipe can't be cooked. A recipe that doesn't exist gets
/// no retry button, because trying again won't help.
class CookError extends StatelessWidget {
  const new({required this.error, required this.onRetry, super.key});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final canRetry = error is! NotFoundFailure;

    return Center(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
        child: Column(
          mainAxisSize: .min,
          spacing: AppSpacing.gap18,
          children: [
            Text(
              switch (error) {
                NotFoundFailure() => texts.recipeNotFound,
                NetworkFailure() => texts.cookOffline,
                _ => texts.recipeLoadError,
              },
              textAlign: .center,
              style: AppTypography.body.copyWith(
                color: Theme.of(context).colorScheme.onInverseSurface,
              ),
            ),
            if (canRetry)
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
