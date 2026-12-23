import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/ingredient_tile.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/pantry/domain/entities/used_up.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// One ingredient after cooking. A tap goes from "enough" to "running low"
/// to "used up" and round again.
class UsedUpChip extends StatelessWidget {
  const new({
    required this.ingredient,
    required this.languageCode,
    required this.said,
    required this.onTap,
    super.key,
  });

  final Ingredient ingredient;
  final String languageCode;
  final UsedUp said;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final name = ingredient.name.resolve(languageCode);
    final tag = switch (said) {
      UsedUp.enough => null,
      UsedUp.low => texts.levelLow,
      UsedUp.out => texts.levelOut,
    };

    return Pressable(
      onTap: onTap,
      semanticLabel: tag == null ? name : '$name, $tag',
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        child: Padding(
          padding: const .fromLTRB(5, 5, AppSpacing.gap12, 5),
          child: Row(
            mainAxisSize: .min,
            spacing: AppSpacing.gap8,
            children: [
              IngredientTile(
                icon: ingredient.icon,
                color: Color(ingredient.color),
                isRound: true,
              ),
              Flexible(child: Text(name, style: AppTypography.label)),
              BlurSwap(
                child: tag == null
                    ? const SizedBox.shrink()
                    : _Tag(key: ValueKey(said), text: tag, said: said),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const new({required this.text, required this.said, super.key});

  final String text;
  final UsedUp said;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Container(
      padding: const .symmetric(
        horizontal: AppSpacing.gap8,
        vertical: AppSpacing.gap6,
      ),
      decoration: BoxDecoration(
        color: said == UsedUp.low ? palette.saffron : palette.tomato,
        borderRadius: AppRadii.pill,
      ),
      child: Text(
        text,
        style: AppTypography.captionSmallStrong.copyWith(color: AppColors.ink),
      ),
    );
  }
}
