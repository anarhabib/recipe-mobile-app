import 'package:flutter/widgets.dart';
import 'package:mise/core/widgets/cover_page.dart';

/// Lets a finger pull a [CoverPage] down to close it, next to its cross
/// (animation 52 in `docs/DESIGN.md`). The page follows the finger; let go
/// early, it slides back up.
class PullDownToClose extends StatelessWidget {
  const new({required this.onClose, required this.child, super.key});

  /// Does the same as the cross.
  final VoidCallback onClose;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route is! CoverRoute<Object?>) return child;

    final height = MediaQuery.sizeOf(context).height;

    return GestureDetector(
      behavior: .opaque,
      // Screen readers use the cross.
      excludeFromSemantics: true,
      onVerticalDragUpdate: (details) => route.pull(details.delta.dy / height),
      onVerticalDragEnd: (details) {
        final speed = details.velocity.pixelsPerSecond.dy / height;
        if (route.release(speed)) onClose();
      },
      child: child,
    );
  }
}
