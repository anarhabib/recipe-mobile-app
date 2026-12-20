import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/profile/presentation/widgets/profile_card.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// A glass row on Profile that opens another screen, such as Favorites.
class ProfileLinkRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.detail,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final String title;

  /// What is inside, such as "3 recipes".
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // The title and the detail are read as one button.
    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        pressedScale: ProfileLayout.rowPressedScale,
        child: ProfileCard(
          borderRadius: ProfileLayout.rowRadius,
          inset: ProfileLayout.rowInset,
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              _IconCircle(icon: icon, color: iconColor),
              // With large text, a long detail goes under the title.
              Expanded(
                child: Wrap(
                  alignment: .spaceBetween,
                  crossAxisAlignment: .center,
                  spacing: AppSpacing.gap12,
                  children: [
                    Text(title, style: AppTypography.titleSmall),
                    Text(
                      detail,
                      style: AppTypography.caption.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconCircle extends StatelessWidget {
  const new({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ProfileLayout.rowCircle,
      height: ProfileLayout.rowCircle,
      decoration: BoxDecoration(
        color: AppPalette.of(context).oliveTint,
        shape: .circle,
      ),
      child: Icon(icon, size: ProfileLayout.rowIcon, color: color),
    );
  }
}
