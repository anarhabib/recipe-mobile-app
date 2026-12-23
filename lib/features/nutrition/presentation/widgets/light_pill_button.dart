import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';

/// A light glass button, as wide as its text, for a second choice.
class LightPillButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        // See WeekStrip: no blur on the smooth gradient.
        blurred: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Padding(
            padding: const .symmetric(horizontal: AppSpacing.gap18),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(label, style: AppTypography.labelStrong),
            ),
          ),
        ),
      ),
    );
  }
}
