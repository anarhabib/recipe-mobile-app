import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/draw_check.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/strike_text.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// One thing to buy. A tap ticks it off: the tick draws itself and a line
/// crosses the name out (animations 15 and 21).
class BasketItemRow extends StatelessWidget {
  const new({
    required this.name,
    required this.amount,
    required this.isBought,
    required this.onTap,
    super.key,
  });

  final String name;

  /// With its unit, such as `400 q`.
  final String amount;
  final bool isBought;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        toggled: isBought,
        pressedScale: BasketLayout.rowPressedScale,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(
            vertical: AppSpacing.gap8,
            horizontal: AppSpacing.gap6,
          ),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: AppPalette.of(context).track),
            ),
          ),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              DrawCheck(
                checked: isBought,
                color: colors.primary,
                markColor: colors.onPrimary,
              ),
              Expanded(child: _Name(name, isBought: isBought)),
              Text(
                amount,
                style: AppTypography.caption.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fades a little while the line is drawn across it.
class _Name extends StatelessWidget {
  const new(this.name, {required this.isBought});

  final String name;
  final bool isBought;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isBought ? BasketLayout.boughtOpacity : 1,
      duration: ReducedMotion.duration(context, AppDurations.strikeDraw),
      curve: AppCurves.smoothOut,
      child: StrikeText(name, struck: isBought, style: AppTypography.label),
    );
  }
}
