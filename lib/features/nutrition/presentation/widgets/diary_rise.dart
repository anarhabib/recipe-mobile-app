import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/blur_rise.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// The entrance of a block on the Diary. Block 0 comes first, and each next
/// [order] a little later.
class DiaryRise extends StatelessWidget {
  const new({required this.child, this.order = 0, super.key});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    return BlurRise(
      duration: AppDurations.diaryRise,
      delay: AppDurations.diaryRiseStagger * order,
      distance: DiaryLayout.riseDistance,
      child: child,
    );
  }
}
