import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The small full heart on a favorite recipe's photo card. It only shows
/// something; the card's own label says it to screen readers.
class PhotoCardHeart extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: AppGlass.darkButton,
      tinted: true,
      shadows: const [],
      child: SizedBox.square(
        dimension: DiscoverLayout.pillHeight,
        child: Icon(
          Icons.favorite_rounded,
          size: DiscoverLayout.heartIcon,
          color: AppPalette.of(context).saffron,
        ),
      ),
    );
  }
}
