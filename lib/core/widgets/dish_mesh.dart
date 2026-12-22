import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_mesh.dart';
import 'package:mise/core/widgets/mesh_background.dart';

/// The olive of the opening with soft glows in a dish's own [colors], in the
/// place of a photo that isn't there (DESIGN.md §1d).
///
/// Grays, near-black and cream look dirty on olive, so only the lively
/// colors are used, or the app's own ones when there are none.
class DishMesh extends StatelessWidget {
  const new({required this.colors, this.child, super.key});

  static const _leastSaturation = 0.4;
  static const _leastBrightness = 0.45;

  final List<Color> colors;
  final Widget? child;

  static bool _isLively(Color color) {
    final hsv = HSVColor.fromColor(color);

    return hsv.saturation >= _leastSaturation && hsv.value >= _leastBrightness;
  }

  @override
  Widget build(BuildContext context) {
    final lively = colors.where(_isLively).toList();

    return MeshBackground(
      // Olive in both modes, like the opening.
      base: AppColors.olive,
      glows: lively.isEmpty ? AppMesh.glows : lively,
      child: child,
    );
  }
}
