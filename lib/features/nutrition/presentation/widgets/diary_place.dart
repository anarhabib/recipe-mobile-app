import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/window_size.dart';
import 'package:mise/core/widgets/two_pane.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// Places the week with its card, and the day's lists: one under the other
/// on a phone, side by side on a wide screen.
class DiaryPlace extends StatelessWidget {
  const new({required this.day, required this.lists, super.key});

  final Widget day;

  /// What was eaten and what is planned.
  final List<Widget> lists;

  @override
  Widget build(BuildContext context) {
    const side = DiaryLayout.cardSide;

    return Padding(
      padding: const .symmetric(horizontal: side),
      child: WindowSize.of(context).isCompact
          ? Column(crossAxisAlignment: .stretch, children: [day, ...lists])
          : TwoPane(
              side: side,
              start: day,
              end: Column(crossAxisAlignment: .stretch, children: lists),
            ),
    );
  }
}
