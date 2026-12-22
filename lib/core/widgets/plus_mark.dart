import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The small ink pill "Plus" next to a feature of Nush Plus, with the
/// logo's saffron dot (`docs/DESIGN.md` §9).
class PlusMark extends StatelessWidget {
  const new({super.key});

  static const _dot = 4.0;
  static const _dotGap = 5.0;
  static const _inset = EdgeInsets.symmetric(
    horizontal: AppSpacing.gap8,
    vertical: 3,
  );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: _inset,
        child: Row(
          mainAxisSize: .min,
          spacing: _dotGap,
          children: [
            Text(
              AppLocalizations.of(context).plusMark,
              style: AppTypography.plusMark.copyWith(
                color: colors.onInverseSurface,
              ),
            ),
            const SizedBox.square(
              dimension: _dot,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.saffron,
                  shape: .circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
