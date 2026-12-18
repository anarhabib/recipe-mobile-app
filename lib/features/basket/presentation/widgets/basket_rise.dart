import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/blur_rise.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// The entrance of a block on the Basket. Block 0 comes first, and each
/// next [order] a little later.
class BasketRise extends StatelessWidget {
  const new({required this.child, this.order = 0, super.key});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    return BlurRise(
      duration: AppDurations.basketRise,
      delay: AppDurations.basketRiseStagger * order,
      distance: BasketLayout.riseDistance,
      child: child,
    );
  }
}
