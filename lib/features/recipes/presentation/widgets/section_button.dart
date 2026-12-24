import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';

/// The ink pill between ✕ and ♥ that names the open section. A tap opens
/// every section (`docs/DESIGN.md` §5).
class SectionButton extends StatelessWidget {
  const new({
    required this.label,
    required this.picture,
    required this.onTap,
    super.key,
  });

  /// The round picture's width.
  static const pictureSize = 44.0;

  /// The same gap around the picture on three sides.
  static const double _inset = (SwipeLayout.button - pictureSize) / 2;

  final String label;
  final Widget picture;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      semanticLabel: AppLocalizations.of(context).discoverCategories,
      child: Container(
        height: SwipeLayout.button,
        padding: const .only(left: _inset, right: AppSpacing.gap14),
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap10,
          children: [
            picture,
            Flexible(
              child: Text(
                label,
                maxLines: 2,
                overflow: .ellipsis,
                style: AppTypography.labelStrong.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_up_rounded,
              color: colors.onInverseSurface,
            ),
          ],
        ),
      ),
    );
  }
}
