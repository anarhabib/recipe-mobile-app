import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// Says that ordering doesn't work yet.
class SoonTag extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      shadows: const [],
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap10,
          vertical: AppSpacing.gap6,
        ),
        child: Text(
          AppLocalizations.of(context).basketSoon,
          style: AppTypography.captionSmallStrong.copyWith(
            color: colors.primary,
          ),
        ),
      ),
    );
  }
}
