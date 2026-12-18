import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// A light glass card on the mesh gradient (`docs/DESIGN.md` §0).
class ProfileCard extends StatelessWidget {
  const new({
    required this.borderRadius,
    required this.inset,
    required this.child,
    super.key,
  });

  final BorderRadius borderRadius;

  /// The padding around [child], the same on every side.
  final double inset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: borderRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // Blurring the smooth gradient behind it would change nothing.
      blurred: false,
      child: Padding(padding: .all(inset), child: child),
    );
  }
}
