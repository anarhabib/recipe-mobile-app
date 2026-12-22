import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// "Share the result" at the bottom of the dark ring card.
class RingShareButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  static const double _icon = 18;

  @override
  Widget build(BuildContext context) {
    const light = AppColors.onDark;

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        padding: const .symmetric(horizontal: AppSpacing.gap14),
        decoration: BoxDecoration(
          color: light.withValues(alpha: AppGlass.darkFill),
          borderRadius: AppRadii.pill,
          border: Border.all(
            color: light.withValues(alpha: AppGlass.darkBorder),
          ),
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: AppSpacing.gap8,
          children: [
            const Icon(Icons.share_outlined, size: _icon, color: light),
            Flexible(
              child: Text(
                AppLocalizations.of(context).shareDay,
                style: AppTypography.labelStrong.copyWith(color: light),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
