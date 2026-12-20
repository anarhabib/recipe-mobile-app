import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// A round button on light pages: a 46 px glass circle in a 48 px tap area.
class GlassIconButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
    this.iconSize,
    this.blurred = false,
    super.key,
  });

  final IconData icon;

  /// For screen readers, because the button has no text.
  final String semanticLabel;
  final VoidCallback onTap;

  /// Null means the normal size of an icon, 24.
  final double? iconSize;

  /// Whether what scrolls behind the button is blurred.
  final bool blurred;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Pressable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Center(
          child: GlassSurface(
            borderRadius: AppRadii.pill,
            fill: surface.withValues(alpha: AppGlass.meshCardFill),
            blurred: blurred,
            child: SizedBox.square(
              dimension: AppSpacing.iconButton,
              child: Icon(icon, size: iconSize),
            ),
          ),
        ),
      ),
    );
  }
}
