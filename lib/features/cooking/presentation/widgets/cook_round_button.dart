import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// A round dark glass button with a white icon, such as Close.
///
/// Without [onTap] it is faded, and screen readers hear that it is off.
class CookRoundButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.iconSize,
    required this.size,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final double iconSize;
  final double size;

  /// What screen readers say.
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final circle = GlassSurface(
      borderRadius: AppRadii.pill,
      dark: true,
      child: SizedBox.square(
        dimension: size,
        child: Icon(
          icon,
          size: iconSize,
          color: Theme.of(context).colorScheme.onInverseSurface,
        ),
      ),
    );
    final onTap = this.onTap;

    if (onTap == null) {
      return Semantics(
        button: true,
        enabled: false,
        label: label,
        child: Opacity(opacity: CookLayout.disabledOpacity, child: circle),
      );
    }

    return Pressable(onTap: onTap, semanticLabel: label, child: circle);
  }
}
