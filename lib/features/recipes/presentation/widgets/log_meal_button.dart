import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Writes one serving into the diary. Then it turns into an outlined "In
/// your diary · View", like the basket button (animation 16).
class LogMealButton extends StatelessWidget {
  const new({
    required this.inDiary,
    required this.onLog,
    required this.onOpenDiary,
    super.key,
  });

  final bool inDiary;
  final VoidCallback onLog;
  final VoidCallback onOpenDiary;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);

    return BlurSwap(
      scaleFrom: RecipeDetailLayout.morphScale,
      blur: RecipeDetailLayout.morphBlur,
      duration: AppDurations.buttonMorph,
      scaleCurve: AppCurves.spring,
      child: inDiary
          ? RecipeActionButton(
              key: const ValueKey('in diary'),
              icon: Icons.check_rounded,
              label: texts.recipeInDiary,
              fill: colors.surface.withValues(
                alpha: RecipeDetailLayout.inBasketFill,
              ),
              contentColor: colors.primary,
              border: colors.primary,
              onTap: onOpenDiary,
            )
          : RecipeActionButton(
              key: const ValueKey('log meal'),
              // The Diary tab's icon.
              icon: Icons.article_outlined,
              label: texts.recipeLogMeal,
              fill: colors.surface.withValues(
                alpha: RecipeDetailLayout.howToFill,
              ),
              contentColor: colors.onSurface,
              tinted: false,
              onTap: onLog,
            ),
    );
  }
}
