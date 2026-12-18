import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The dark tinted-glass "Cook this" pill under the recipe card.
class CookThisButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      pressedScale: 0.94,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.inverseSurface.withValues(alpha: DiscoverLayout.cookFill),
        tinted: true,
        shadows: AppShadows.glassTinted,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(horizontal: AppSpacing.gap18),
          child: Row(
            mainAxisSize: .min,
            spacing: AppSpacing.gap8,
            children: [
              Text(
                AppLocalizations.of(context).discoverCookThis,
                style: AppTypography.labelStrong.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
              Icon(
                Icons.north_east,
                size: DiscoverLayout.cookArrow,
                color: colors.onInverseSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
