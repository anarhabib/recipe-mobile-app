import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The ink "Instagram Story" button with a white arrow knob at its end.
class ShareMainButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        height: StoryLayout.mainButton,
        padding: const .only(
          left: AppSpacing.gap22,
          right: StoryLayout.knobGap,
        ),
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.button.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
            ),
            Container(
              width: StoryLayout.mainKnob,
              height: StoryLayout.mainKnob,
              decoration: BoxDecoration(
                color: colors.onInverseSurface,
                shape: .circle,
              ),
              child: Icon(
                Icons.arrow_outward_rounded,
                size: StoryLayout.arrow,
                color: colors.inverseSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
