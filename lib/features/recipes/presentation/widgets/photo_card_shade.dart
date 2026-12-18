import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The dark shade over a card's photo, so the white texts on it stay
/// readable.
class PhotoCardShade extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const opacities = [
      DiscoverLayout.shadeTop,
      DiscoverLayout.shadeText,
      0.0,
      DiscoverLayout.shadeBottom,
    ];

    return LayoutBuilder(
      builder: (context, constraints) => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: .topCenter,
            end: .bottomCenter,
            stops: [
              0,
              DiscoverLayout.shadeTextEnd / constraints.maxHeight,
              DiscoverLayout.shadeClearAt,
              1,
            ],
            colors: [
              for (final opacity in opacities)
                AppColors.photoShade.withValues(alpha: opacity),
            ],
          ),
        ),
      ),
    );
  }
}
