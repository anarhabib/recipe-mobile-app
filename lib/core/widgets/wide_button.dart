import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The wide ink button at the end of a page, such as "Save".
class WideButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        padding: const .symmetric(horizontal: AppSpacing.gap18),
        alignment: .center,
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: Text(
          label,
          textAlign: .center,
          style: AppTypography.button.copyWith(color: colors.onInverseSurface),
        ),
      ),
    );
  }
}
