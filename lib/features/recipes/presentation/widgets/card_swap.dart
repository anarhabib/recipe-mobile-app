import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The recipe card and the light card behind it slide in from the right,
/// slightly turned, whenever [swapKey] changes (animation 7). The back card
/// follows 80 ms later.
///
/// Both cards also come in this way when the screen first shows them.
class CardSwap extends StatefulWidget {
  const new({
    required this.swapKey,
    required this.back,
    required this.front,
    super.key,
  });

  /// Changes when a new recipe is shown, such as the kitchen's id.
  final Object swapKey;
  final Widget back;
  final Widget front;

  @override
  State<CardSwap> createState() => _CardSwapState();
}

class _CardSwapState extends State<CardSwap>
    with SingleTickerProviderStateMixin {
  static final Duration _total =
      AppDurations.backCardDelay + AppDurations.backCardSwap;

  late final _swap = AnimationController(vsync: this, duration: _total);
  late final _front = CurvedAnimation(
    parent: _swap,
    curve: Interval(
      0,
      _share(AppDurations.cardSwap),
      curve: AppCurves.smoothOut,
    ),
  );
  late final _back = CurvedAnimation(
    parent: _swap,
    curve: Interval(
      _share(AppDurations.backCardDelay),
      1,
      curve: AppCurves.smoothOut,
    ),
  );

  /// How much of the whole swap [part] takes.
  static double _share(Duration part) {
    return part.inMicroseconds / _total.inMicroseconds;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_swap.isAnimating || _swap.isCompleted) return;

    _play();
  }

  @override
  void didUpdateWidget(CardSwap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.swapKey == widget.swapKey) return;

    _play();
  }

  void _play() {
    if (ReducedMotion.isOn(context)) {
      _swap.value = 1;
    } else {
      _swap.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _front.dispose();
    _back.dispose();
    _swap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: .none,
      children: [
        Positioned(
          left: DiscoverLayout.backCardLeft,
          right: DiscoverLayout.backCardRight,
          top: DiscoverLayout.backCardTop,
          height: DiscoverLayout.cardHeight,
          child: _SlideIn(progress: _back, child: widget.back),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: DiscoverLayout.cardHeight,
          child: _SlideIn(progress: _front, child: widget.front),
        ),
      ],
    );
  }
}

/// Moves [child] from a little to the right and turned into place, fading
/// in, as [progress] goes from 0 to 1.
class _SlideIn extends StatelessWidget {
  const new({required this.progress, required this.child});

  final Animation<double> progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, card) {
        final rest = 1 - progress.value;

        return Opacity(
          opacity: progress.value,
          child: Transform.translate(
            offset: Offset(DiscoverLayout.swapShift * rest, 0),
            child: Transform.rotate(
              angle: DiscoverLayout.swapAngle * rest,
              child: card,
            ),
          ),
        );
      },
      child: child,
    );
  }
}
