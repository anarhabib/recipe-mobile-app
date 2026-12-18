import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The sheet over the bottom of the photo, on the shared mesh gradient. It
/// slides up into place when the screen opens (animation 11).
///
/// It is built on the first frame, even while the recipe loads, and only
/// its [child] changes. flutter_animate starts a timer for each new chain,
/// so one made after loading would outlive a test.
class RecipeSheet extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
          decoration: const BoxDecoration(
            borderRadius: AppRadii.sheet,
            boxShadow: AppShadows.sheet,
          ),
          child: ClipRRect(
            borderRadius: AppRadii.sheet,
            child: MeshBackground(
              child: Column(
                children: [
                  const _Handle(),
                  Expanded(child: child),
                ],
              ),
            ),
          ),
        )
        .animateOnce(context, delay: AppDurations.sheetRiseDelay)
        .fadeIn(duration: AppDurations.sheetRise, curve: AppCurves.smoothOut)
        .moveY(
          begin: RecipeDetailLayout.sheetRise,
          end: 0,
          duration: AppDurations.sheetRise,
          curve: AppCurves.smoothOut,
        );
  }
}

/// The small grab bar at the top of the sheet. Decoration only.
class _Handle extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: .only(top: RecipeDetailLayout.handleTop),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.sheetHandle,
          borderRadius: AppRadii.pill,
        ),
        child: SizedBox(
          width: RecipeDetailLayout.handleWidth,
          height: RecipeDetailLayout.handleHeight,
        ),
      ),
    );
  }
}
