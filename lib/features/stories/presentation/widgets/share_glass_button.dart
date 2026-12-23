import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// A light glass button under the main one: "Other app" or "Save picture".
class ShareGlassButton extends StatelessWidget {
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
        fill: colors.surface.withValues(alpha: StoryLayout.glassFill),
        // It sits on the sheet's gradient, which is already soft.
        blurred: false,
        child: SizedBox(
          height: StoryLayout.sideButton,
          child: Center(
            child: Text(
              label,
              textAlign: .center,
              style: AppTypography.labelStrong.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
