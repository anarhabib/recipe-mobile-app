import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/widgets/mesh_background.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The sheet over the bottom of the photo, on the shared mesh gradient. It
/// slides up into place when the screen opens (animation 11).
class RecipeSheet extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      delay: AppDurations.sheetRiseDelay,
      distance: RecipeDetailLayout.sheetRise,
      child: DecoratedBox(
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
      ),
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
