import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/app_layout.dart';

/// Puts [children] in [columns] of the same width, row by row. With one
/// column it is a plain list.
class EvenGrid extends StatelessWidget {
  const new({
    required this.columns,
    required this.children,
    this.spacing = AppLayout.gridGap,
    super.key,
  });

  final int columns;
  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: spacing,
      children: columns == 1
          ? children
          : [
              for (var start = 0; start < children.length; start += columns)
                _row(start),
            ],
    );
  }

  Widget _row(int start) {
    return Row(
      crossAxisAlignment: .start,
      spacing: spacing,
      children: [
        for (var index = start; index < start + columns; index++)
          Expanded(
            // An empty place keeps the last row's cards as wide as the rest.
            child: index < children.length
                ? children[index]
                : const SizedBox.shrink(),
          ),
      ],
    );
  }
}
