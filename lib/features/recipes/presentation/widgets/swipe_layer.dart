import 'package:material_ui/material_ui.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_motion.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_stamp.dart';

/// Places one card of the deck. The top card ([depth] 0) follows the finger
/// and tilts; the ones behind grow into its place as it leaves.
class SwipeLayer extends StatelessWidget {
  const new({
    required this.motion,
    required this.depth,
    required this.width,
    required this.child,
    super.key,
  });

  final SwipeMotion motion;
  final int depth;

  /// The card's width.
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isTop = depth == 0;
    final veil = Theme.of(context).colorScheme.surface;

    return AnimatedBuilder(
      animation: motion.changes,
      builder: (context, card) => Transform(
        alignment: .bottomCenter,
        transform: isTop ? _dragged : _waiting,
        // Always here, also on the top card: adding or removing a widget
        // around the card would make it play its entrance again.
        child: ColorFiltered(
          colorFilter: .mode(
            veil.withValues(alpha: SwipeLayout.depthVeil * _steps),
            .srcATop,
          ),
          child: card,
        ),
      ),
      // Only the top card can be tapped and read.
      child: IgnorePointer(
        ignoring: !isTop,
        child: ExcludeSemantics(
          excluding: !isTop,
          child: Stack(
            children: [
              child,
              if (isTop)
                Positioned.fill(
                  child: SwipeStamp(motion: motion, width: width),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// How many places this card is behind the top one. It shrinks to the next
  /// place while the top card is dragged away.
  double get _steps => depth == 0 ? 0 : depth - motion.progress(width);

  Matrix4 get _dragged {
    final offset = motion.offset;

    return Matrix4.translationValues(offset, 0, 0)
      ..rotateZ(offset / width * SwipeLayout.tilt);
  }

  Matrix4 get _waiting {
    final scale = 1 - SwipeLayout.depthScale * _steps;

    return Matrix4.translationValues(0, SwipeLayout.depthDrop * _steps, 0)
      ..scaleByDouble(scale, scale, 1, 1);
  }
}
