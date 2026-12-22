import 'package:flutter/widgets.dart';
import 'package:mise/core/layout/app_layout.dart';

/// Keeps a column at a comfortable width in the middle of a wide screen.
/// On a phone it changes nothing.
class ContentWidth extends StatelessWidget {
  const new({
    required this.child,
    this.maxWidth = AppLayout.contentMax,
    super.key,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: SizedBox(width: double.infinity, child: child),
      ),
    );
  }
}
