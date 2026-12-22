import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The small dark glass pill with a dish's numbers on a photo card.
class PhotoCardPill extends StatelessWidget {
  const new({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: AppGlass.darkButton,
      tinted: true,
      shadows: const [],
      child: Container(
        constraints: const BoxConstraints(minHeight: DiscoverLayout.pillHeight),
        padding: const .symmetric(horizontal: AppSpacing.gap14),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            text,
            maxLines: 1,
            style: AppTypography.captionStrong.copyWith(
              color: AppColors.onDark,
            ),
          ),
        ),
      ),
    );
  }
}
