import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';

/// The wide white button at the bottom of How to make, with ink text
/// (`docs/DESIGN.md` §0: white on dark photo screens). It has no shadow:
/// on the dark background one shows as a smudge.
class CookMainButton extends StatelessWidget {
  const new({
    required this.label,
    required this.icon,
    required this.onTap,
    this.iconFirst = false,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  /// Next has its arrow after the text; Done has its check before it.
  final bool iconFirst;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final mark = Icon(
      icon,
      size: CookLayout.actionIcon,
      color: colors.onSurface,
    );

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        padding: const .symmetric(horizontal: AppSpacing.gap16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: AppSpacing.gap8,
          children: [
            if (iconFirst) mark,
            Flexible(
              child: Text(
                label,
                textAlign: .center,
                style: AppTypography.button.copyWith(color: colors.onSurface),
              ),
            ),
            if (!iconFirst) mark,
          ],
        ),
      ),
    );
  }
}
