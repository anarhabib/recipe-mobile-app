import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// Flies a dot in an arc from one widget to another, such as from a + button
/// to the basket (animation 10 in `docs/DESIGN.md`).
abstract final class FlyToTarget {
  /// How high the arc rises above the higher of the two ends.
  static const double arcHeight = 160;

  /// Flies a [color] dot from the widget of [from] to the widget [to] is
  /// attached to. The future completes when the dot arrives, or at once
  /// when animations are off or either widget can't be found.
  static Future<void> fly(
    BuildContext from, {
    required GlobalKey to,
    required Color color,
    double size = 24,
  }) {
    // The root overlay is above the floating nav, so the dot passes over it.
    final overlay = Overlay.of(from, rootOverlay: true);
    final start = _centerOf(from, overlay.context);
    final end = _centerOf(to.currentContext, overlay.context);
    if (start == null || end == null || ReducedMotion.isOn(from)) {
      return Future.value();
    }

    final arrived = Completer<void>();
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _FlyingDot(
        start: start,
        end: end,
        color: color,
        size: size,
        onArrived: () {
          entry
            ..remove()
            ..dispose();
          arrived.complete();
        },
      ),
    );
    overlay.insert(entry);

    return arrived.future;
  }

  /// The center of [context]'s widget, measured inside the overlay.
  static Offset? _centerOf(BuildContext? context, BuildContext overlay) {
    final box = context?.findRenderObject();
    final overlayBox = overlay.findRenderObject();
    if (box is! RenderBox || overlayBox is! RenderBox || !box.hasSize) {
      return null;
    }

    return box.localToGlobal(
      box.size.center(Offset.zero),
      ancestor: overlayBox,
    );
  }
}

class _FlyingDot extends StatefulWidget {
  const new({
    required this.start,
    required this.end,
    required this.color,
    required this.size,
    required this.onArrived,
  });

  final Offset start;
  final Offset end;
  final Color color;
  final double size;
  final VoidCallback onArrived;

  @override
  State<_FlyingDot> createState() => _FlyingDotState();
}

class _FlyingDotState extends State<_FlyingDot>
    with SingleTickerProviderStateMixin {
  late final _flight = AnimationController(
    vsync: this,
    duration: AppDurations.flyToBasket,
  );
  late final _progress = CurvedAnimation(parent: _flight, curve: AppCurves.fly);

  // It swells near the top of the arc, then shrinks and fades into the
  // target.
  static final TweenSequence<double> _scale = TweenSequence([
    TweenSequenceItem(tween: Tween<double>(begin: 1, end: 1.3), weight: 45),
    TweenSequenceItem(tween: Tween<double>(begin: 1.3, end: 0.3), weight: 55),
  ]);
  static final TweenSequence<double> _opacity = TweenSequence([
    TweenSequenceItem(tween: ConstantTween<double>(1), weight: 45),
    TweenSequenceItem(tween: Tween<double>(begin: 1, end: 0), weight: 55),
  ]);

  @override
  void initState() {
    super.initState();
    unawaited(_flight.forward().whenComplete(widget.onArrived));
  }

  @override
  void dispose() {
    _progress.dispose();
    _flight.dispose();
    super.dispose();
  }

  /// A point on the curve from start to end, which bends up above both,
  /// at [time] between 0 and 1.
  Offset _pointAt(double time) {
    final start = widget.start;
    final end = widget.end;
    final control = Offset(
      (start.dx + end.dx) / 2,
      math.min(start.dy, end.dy) - FlyToTarget.arcHeight,
    );
    final rest = 1 - time;

    return start * (rest * rest) +
        control * (2 * rest * time) +
        end * (time * time);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progress,
      builder: (context, dot) {
        final time = _progress.value;
        final center = _pointAt(time);

        return Positioned(
          left: center.dx - widget.size / 2,
          top: center.dy - widget.size / 2,
          child: Opacity(
            opacity: _opacity.transform(time),
            child: Transform.scale(scale: _scale.transform(time), child: dot),
          ),
        );
      },
      child: IgnorePointer(
        child: SizedBox.square(
          dimension: widget.size,
          child: DecoratedBox(
            decoration: BoxDecoration(color: widget.color, shape: .circle),
          ),
        ),
      ),
    );
  }
}
