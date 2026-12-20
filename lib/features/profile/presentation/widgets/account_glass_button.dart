import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// A wide glass button, the quieter one next to `AccountButton`.
class AccountGlassButton extends StatelessWidget {
  const new({required this.label, required this.onTap, this.icon, super.key});

  final String label;
  final VoidCallback onTap;

  /// In front of the label, such as Google's logo.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
          child: Row(
            mainAxisAlignment: .center,
            spacing: AppSpacing.gap10,
            children: [
              ?icon,
              Flexible(child: Text(label, style: AppTypography.button)),
            ],
          ),
        ),
      ),
    );
  }
}
