import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// The scrolling column of a `LightPage`: [children] from the top and
/// [lowChildren] at the bottom of the screen.
class PageScroll extends StatelessWidget {
  const new({
    required this.padding,
    required this.children,
    this.lowChildren = const [],
    super.key,
  });

  final EdgeInsets padding;
  final List<Widget> children;
  final List<Widget> lowChildren;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // At least as tall as the screen, so there is a bottom to sit on.
        final room = max<double>(0, constraints.maxHeight - padding.vertical);

        return SingleChildScrollView(
          // Scrolling puts the keyboard of a search field away.
          keyboardDismissBehavior: .onDrag,
          padding: padding,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: lowChildren.isEmpty ? 0 : room,
            ),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap18,
              children: [
                _Block(children: children),
                if (lowChildren.isNotEmpty) _Block(children: lowChildren),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Block extends StatelessWidget {
  const new({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: children,
    );
  }
}
