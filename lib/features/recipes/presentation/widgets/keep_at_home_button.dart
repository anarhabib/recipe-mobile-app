import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// A small glass pill that puts the [count] newly ticked ingredients into
/// the pantry. It is drawn 36 px tall in a 48 px tap area.
class KeepAtHomeButton extends StatelessWidget {
  const new({required this.count, required this.onTap, super.key});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return Semantics(
      button: true,
      label: texts.recipeKeepAtHomeLabel(count),
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: GlassSurface(
              borderRadius: AppRadii.pill,
              fill: surface.withValues(alpha: AppGlass.meshCardFill),
              blurred: false,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: RecipeDetailLayout.keepHeight,
                ),
                child: _Label(text: texts.recipeKeepAtHome(count)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.gap12),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          // The pantry's icon on Profile.
          const Icon(
            Icons.kitchen_outlined,
            size: RecipeDetailLayout.buttonIcon,
          ),
          Flexible(child: Text(text, style: AppTypography.caption)),
        ],
      ),
    );
  }
}
