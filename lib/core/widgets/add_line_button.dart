import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';

/// "+ Add an ingredient" in a white pill as wide as the list above it.
class AddLineButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
        blurred: false,
        child: SizedBox(
          height: AppSpacing.tapTarget,
          child: Row(
            mainAxisAlignment: .center,
            spacing: AppSpacing.gap6,
            children: [
              Icon(Icons.add_rounded, color: colors.onSurface),
              Text(label, style: AppTypography.labelStrong),
            ],
          ),
        ),
      ),
    );
  }
}
