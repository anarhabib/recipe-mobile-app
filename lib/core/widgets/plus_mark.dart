import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The small ink pill "Plus" with a saffron dot next to a Plus feature
/// (DESIGN.md §9). It says what the feature is, and never locks anything.
class PlusMark extends StatelessWidget {
  const new({super.key});

  static const _dot = 4.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const .symmetric(horizontal: AppSpacing.gap8, vertical: _dot),
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        borderRadius: AppRadii.pill,
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: _dot,
        children: [
          Text(
            AppLocalizations.of(context).plusMark,
            style: AppTypography.micro.copyWith(
              color: colors.onInverseSurface,
              fontWeight: .w700,
            ),
          ),
          Container(
            width: _dot,
            height: _dot,
            decoration: BoxDecoration(color: colors.secondary, shape: .circle),
          ),
        ],
      ),
    );
  }
}
