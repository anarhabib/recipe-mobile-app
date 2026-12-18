import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/strike_text.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// The name of something to buy. Once bought, it fades a little while a line
/// is drawn across it (animation 21).
class BasketItemName extends StatelessWidget {
  const new(this.name, {required this.isBought, super.key});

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
