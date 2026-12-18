import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/blur_rise.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_layout.dart';

/// The entrance of a block on My pantry. Block 0 comes first, and each next
/// [order] a little later.
class PantryRise extends StatelessWidget {
  const new({required this.child, this.order = 0, super.key});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    return BlurRise(
      duration: AppDurations.profileRise,
      delay: AppDurations.profileRiseStagger * order,
      distance: PantryLayout.riseDistance,
      child: child,
    );
  }
}
