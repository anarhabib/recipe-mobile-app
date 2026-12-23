import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_layout.dart';

/// "+ I cooked it too", the first tile of the strip. It is as wide as its
/// words.
class AddCookedTile extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.listCardSmall,
        fill: colors.surface.withValues(alpha: CookedLayout.tileFill),
        // It sits on the sheet, which is already soft.
        blurred: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: CookedLayout.tile,
            minHeight: CookedLayout.tile,
          ),
          child: Padding(
            padding: const .all(AppSpacing.gap10),
            child: Column(
              mainAxisAlignment: .center,
              spacing: AppSpacing.gap6,
              children: [
                Icon(
                  Icons.add_a_photo_outlined,
                  size: CookedLayout.addIcon,
                  color: colors.primary,
                ),
                Text(
                  AppLocalizations.of(context).cookedMe,
                  style: AppTypography.captionStrong,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
