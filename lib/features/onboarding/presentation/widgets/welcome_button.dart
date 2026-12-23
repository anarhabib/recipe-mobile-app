import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/pressable.dart';

/// The full-width white button at the bottom of Welcome. A new [label]
/// swaps in with a short blur (animation 5).
class WelcomeButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        height: AppSpacing.ctaHeight,
        alignment: .center,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadii.pill,
        ),
        child: BlurSwap(
          child: Text(
            label,
            key: ValueKey(label),
            style: AppTypography.button.copyWith(color: colors.onSurface),
          ),
        ),
      ),
    );
  }
}
