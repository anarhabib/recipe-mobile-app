import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// What the sheet shows when the recipe can't be shown. A recipe that
/// doesn't exist gets no retry button, because trying again won't help.
class RecipeDetailError extends StatelessWidget {
  const new({required this.notFound, required this.onRetry, super.key});

  final bool notFound;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .fromLTRB(
        RecipeDetailLayout.sheetSide,
        AppSpacing.gap22,
        RecipeDetailLayout.sheetSide,
        0,
      ),
      child: Column(
        spacing: AppSpacing.gap18,
        children: [
          Text(
            notFound ? texts.recipeNotFound : texts.recipeLoadError,
            textAlign: .center,
            style: AppTypography.body.copyWith(color: colors.onSurface),
          ),
          if (!notFound)
            Pressable(
              onTap: onRetry,
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.tapTarget,
                ),
                padding: const .symmetric(horizontal: AppSpacing.gap22),
                decoration: BoxDecoration(
                  color: colors.inverseSurface,
                  borderRadius: AppRadii.pill,
                ),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    texts.retry,
                    style: AppTypography.labelStrong.copyWith(
                      color: colors.onInverseSurface,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
