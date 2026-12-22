import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The wide main button of a light page: ink, with an arrow in a round knob
/// at its end (`docs/DESIGN.md` §0).
class KnobButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  static const double _inset = AppSpacing.gap6;
  static const double _knob = AppSpacing.ctaHeight - 2 * _inset;
  static const _arrow = 20.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        padding: const .fromLTRB(AppSpacing.gap22, _inset, _inset, _inset),
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.button.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
            ),
            Container(
              width: _knob,
              height: _knob,
              decoration: BoxDecoration(
                color: colors.onInverseSurface,
                shape: .circle,
              ),
              child: Icon(
                Icons.arrow_forward_rounded,
                size: _arrow,
                color: colors.inverseSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
