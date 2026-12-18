import 'package:flutter/widgets.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/recipes/domain/entities/swipe_choice.dart';
import 'package:mise/features/recipes/domain/services/swipe_judge.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';

/// Where the top card of the deck is: under the finger, flying away,
/// springing back (39), or nudging to show that it can be swiped (40).
class SwipeMotion {
  new({required TickerProvider vsync})
    // Its value is a distance in pixels, so it has no limits.
    : _drag = AnimationController.unbounded(vsync: vsync, value: 0),
      _nudge = AnimationController(
        vsync: vsync,
        duration: AppDurations.swipeNudgeDelay + AppDurations.swipeNudge,
      );

  final AnimationController _drag;
  final AnimationController _nudge;

  late final Animation<double> _nudgeOffset = _nudge.drive(_nudgePath);

  /// Tells its listeners when [offset] changes.
  late final Listenable changes = Listenable.merge([_drag, _nudge]);

  // Waits, then goes right, left and back.
  static final _nudgePath = TweenSequence<double>([
    TweenSequenceItem(
      tween: ConstantTween(0),
      weight: AppDurations.swipeNudgeDelay.inMilliseconds.toDouble(),
    ),
    for (final (from, to, share) in const [
      (0.0, 1.0, 0.3),
      (1.0, -1.0, 0.4),
      (-1.0, 0.0, 0.3),
    ])
      TweenSequenceItem(
        tween: Tween(
          begin: from * SwipeLayout.nudge,
          end: to * SwipeLayout.nudge,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: AppDurations.swipeNudge.inMilliseconds * share,
      ),
  ]);

  /// How far the card is from its place, in pixels, positive to the right.
  double get offset => _drag.value + _nudgeOffset.value;

  /// How close the card is to being swiped: 0 at rest, 1 when letting go
  /// would swipe it, on a card of [width].
  double progress(double width) {
    return (offset.abs() / (width * SwipeJudge.distanceShare)).clamp(0, 1);
  }

  void nudge() => _nudge.forward(from: 0);

  /// The finger takes over from wherever the card is.
  void grab() {
    final here = offset;
    _nudge.value = 0;
    _drag.value = here;
  }

  void dragBy(double distance) => _drag.value += distance;

  Future<void> flyAway(
    SwipeChoice choice, {
    required double width,
    required Duration duration,
  }) async {
    grab();
    await _drag.animateTo(
      choice.direction * width * SwipeLayout.flyWidths,
      duration: duration,
      curve: AppCurves.smoothOut,
    );
  }

  void springBack(Duration duration) {
    _drag.animateTo(0, duration: duration, curve: AppCurves.softSpring);
  }

  /// Puts the next card in place.
  void reset() => _drag.value = 0;

  void dispose() {
    _drag.dispose();
    _nudge.dispose();
  }
}
