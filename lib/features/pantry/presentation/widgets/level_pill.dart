import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/pressable.dart';

/// "There is some" or "Running low", and a tap changes it.
class LevelPill extends StatelessWidget {
  const new({
    required this.name,
    required this.isLow,
    required this.onTap,
    super.key,
  });

  final String name;
  final bool isLow;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final label = isLow ? texts.levelLow : texts.levelHave;

    return Pressable(
      onTap: onTap,
      semanticLabel: '$name, $label',
      child: SizedBox(
        height: AppSpacing.tapTarget,
        child: Center(
          widthFactor: 1,
          child: BlurSwap(
            // The pill ends at the row's right edge. In the middle of the
            // wider old one, "Var" would first show too far left.
            alignment: .centerRight,
            child: Container(
              key: ValueKey(isLow),
              padding: const .symmetric(
                horizontal: AppSpacing.gap12,
                vertical: AppSpacing.gap6,
              ),
              decoration: BoxDecoration(
                color: isLow ? palette.saffron : palette.oliveTint,
                borderRadius: AppRadii.pill,
              ),
              child: Text(
                label,
                style: AppTypography.captionStrong.copyWith(
                  // Saffron stays light in dark mode, so its text stays ink.
                  color: isLow
                      ? AppColors.ink
                      : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
