import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/heart_pulse.dart';

/// The heart button on a photo card in a list: full saffron for a favorite,
/// an outline for the rest. A 34 px circle in a 48 px tap area.
class PhotoCardHeart extends StatelessWidget {
  const new({
    required this.title,
    required this.isFavorite,
    required this.onTap,
    super.key,
  });

  /// The dish's name, so screen readers say whose heart this is.
  final String title;
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).favoriteButton;

    return Pressable(
      onTap: onTap,
      toggled: isFavorite,
      semanticLabel: '$title, $label',
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Center(
          child: GlassSurface(
            borderRadius: AppRadii.pill,
            fill: AppGlass.darkButton,
            tinted: true,
            shadows: const [],
            child: SizedBox.square(
              dimension: DiscoverLayout.pillHeight,
              child: HeartPulse(
                beats: isFavorite ? 1 : 0,
                child: Icon(
                  isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: DiscoverLayout.heartIcon,
                  color: isFavorite
                      ? AppPalette.of(context).saffron
                      : AppColors.onDark,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
