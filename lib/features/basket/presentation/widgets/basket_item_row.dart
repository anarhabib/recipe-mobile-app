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
import 'package:mise/features/basket/presentation/widgets/basket_item_texts.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// One thing to buy. A tap ticks it off: the tick draws itself and a line
/// crosses the name out (animations 15 and 21).
class BasketItemRow extends StatelessWidget {
  const new({
    required this.name,
    required this.recipes,
    required this.toBuy,
    required this.needed,
    required this.isBought,
    required this.onTap,
    super.key,
  });

  final String name;

  /// The dishes it is for.
  final String recipes;

  /// Such as `≈ 1 paket · 800 q`. Null when it isn't known how it is sold.
  final String? toBuy;

  /// Such as `480 q lazımdır`. Null when it is the same as [toBuy].
  final String? needed;
  final bool isBought;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final toBuy = this.toBuy;

    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        toggled: isBought,
        pressedScale: BasketLayout.rowPressedScale,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(vertical: AppSpacing.gap8),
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
              Expanded(
                flex: BasketLayout.nameFlex,
                child: BasketItemTexts(
                  first: _Name(name, isBought: isBought),
                  second: recipes,
                ),
              ),
              Expanded(
                flex: BasketLayout.purchaseFlex,
                child: BasketItemTexts(
                  first: toBuy == null
                      ? null
                      : Text(
                          toBuy,
                          textAlign: .end,
                          style: AppTypography.captionStrong,
                        ),
                  second: needed,
                  textAlign: .end,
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
