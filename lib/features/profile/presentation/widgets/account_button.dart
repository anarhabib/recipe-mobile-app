import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// The wide ink button of an account page. While [isBusy], a small spinner
/// is in the place of its [label] and taps do nothing.
class AccountButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onTap,
    this.isBusy = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: isBusy ? () {} : onTap,
      semanticLabel: isBusy ? label : null,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        alignment: .center,
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: BlurSwap(
          child: isBusy
              ? SizedBox.square(
                  dimension: ProfileLayout.spinner,
                  child: CircularProgressIndicator(
                    // Stands still when animations are off.
                    value: ReducedMotion.isOn(context)
                        ? ProfileLayout.stillSpinner
                        : null,
                    strokeWidth: ProfileLayout.spinnerStroke,
                    color: colors.onInverseSurface,
                  ),
                )
              : Text(
                  label,
                  key: ValueKey(label),
                  textAlign: .center,
                  style: AppTypography.button.copyWith(
                    color: colors.onInverseSurface,
                  ),
                ),
        ),
      ),
    );
  }
}
