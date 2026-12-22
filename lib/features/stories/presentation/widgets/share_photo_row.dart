import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// Opens the camera for the user's own photo, or goes back to the recipe's
/// photo once there is one.
class SharePhotoRow extends StatelessWidget {
  const new({required this.hasOwnPhoto, required this.onTap, super.key});

  final bool hasOwnPhoto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: colors.surface.withValues(alpha: StoryLayout.glassFill),
        blurred: false,
        child: Container(
          constraints: const BoxConstraints(minHeight: StoryLayout.sideButton),
          alignment: .center,
          child: BlurSwap(
            child: Row(
              key: ValueKey(hasOwnPhoto),
              mainAxisAlignment: .center,
              spacing: AppSpacing.gap8,
              children: [
                Icon(
                  hasOwnPhoto
                      ? Icons.restaurant_rounded
                      : Icons.photo_camera_rounded,
                  size: StoryLayout.arrow,
                  color: colors.onSurface,
                ),
                Flexible(
                  child: Text(
                    hasOwnPhoto ? texts.shareRecipePhoto : texts.shareOwnPhoto,
                    style: AppTypography.labelStrong.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
