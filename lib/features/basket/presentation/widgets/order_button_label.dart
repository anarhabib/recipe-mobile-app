import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/count_text.dart';

/// The two lines on the order button. They blur out while the knob covers
/// them.
class OrderButtonLabel extends StatelessWidget {
  const new({
    required this.leftCount,
    required this.leftRose,
    required this.isHidden,
    super.key,
  });

  final int leftCount;
  final bool leftRose;
  final bool isHidden;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: isHidden ? 0 : 1),
      duration: ReducedMotion.duration(context, AppDurations.orderLabelFade),
      curve: AppCurves.smoothOut,
      builder: (context, shown, lines) {
        final sigma = BasketLayout.labelBlur * (1 - shown);

        return Opacity(
          opacity: shown,
          // Screen readers keep the button's name while it is covered.
          alwaysIncludeSemantics: true,
          child: ImageFiltered(
            enabled: sigma > 0,
            imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: lines,
          ),
        );
      },
      child: Container(
        constraints: const BoxConstraints(minHeight: BasketLayout.orderCircle),
        // In a Stack a widget is as small as it can be; this one fills the
        // button.
        width: .infinity,
        padding: const .fromLTRB(
          AppSpacing.gap22,
          AppSpacing.gap8,
          BasketLayout.knob + 2 * BasketLayout.knobInset,
          AppSpacing.gap8,
        ),
        alignment: .centerLeft,
        child: _Lines(leftCount: leftCount, leftRose: leftRose),
      ),
    );
  }
}

class _Lines extends StatelessWidget {
  const new({required this.leftCount, required this.leftRose});

  final int leftCount;
  final bool leftRose;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        Text(
          texts.basketOrder,
          style: AppTypography.labelStrong.copyWith(
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
        ),
        CountText(
          count: leftCount,
          words: texts.basketOrderCount(leftCount),
          rose: leftRose,
          style: AppTypography.captionSmall.copyWith(
            color: AppPalette.of(context).onInverseSoft,
          ),
        ),
      ],
    );
  }
}
