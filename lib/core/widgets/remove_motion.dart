import 'package:flutter/widgets.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';

/// Where a row is that can be swiped away: under the finger, resting open,
/// leaving, or showing that it can be swiped (animations 50 and 51).
class RemoveMotion {
  new({required TickerProvider vsync})
    // Its value is a distance in pixels, so it has no limits.
    : _drag = AnimationController.unbounded(vsync: vsync, value: 0),
      _collapse = AnimationController(vsync: vsync),
      _hint = AnimationController(
        vsync: vsync,
        duration: AppDurations.swipeNudgeDelay + AppDurations.removeHint,
      );

  /// How far an open row moves, which is the room for the red button.
  static const openWidth = 60.0;

  /// Past this share of its width, letting go removes the row.
  static const _removeShare = 0.5;

  /// Pixels per second. A flick this fast opens or closes the row.
  static const _flick = 300.0;

  /// So that nothing of the row is left at the side of the screen.
  static const _beyond = 48.0;

  final AnimationController _drag;
  final AnimationController _collapse;
  final AnimationController _hint;

  late final Animation<double> _hintOffset = _hint.drive(_hintPath);

  /// Tells its listeners when something moves.
  late final Listenable changes = Listenable.merge([_drag, _collapse, _hint]);

  // Waits, goes left, rests a moment and comes back.
  static final _hintPath = TweenSequence<double>([
    TweenSequenceItem(
      tween: ConstantTween(0),
      weight: AppDurations.swipeNudgeDelay.inMilliseconds.toDouble(),
    ),
    for (final (from, to, share) in const [
      (0.0, -openWidth, 0.35),
      (-openWidth, -openWidth, 0.3),
      (-openWidth, 0.0, 0.35),
    ])
      TweenSequenceItem(
        tween: Tween(
          begin: from,
          end: to,
        ).chain(CurveTween(curve: AppCurves.easeInOut)),
        weight: AppDurations.removeHint.inMilliseconds * share,
      ),
  ]);

  /// How far the row is from its place. Never to the right.
  double get offset =>
      (_drag.value + _hintOffset.value).clamp(double.negativeInfinity, 0);

  /// How much of the red button there is room for, from 0 to 1.
  double get reveal => (-offset / openWidth).clamp(0, 1);

  /// How much of the row's height is left, from 1 to 0.
  double get height => 1 - AppCurves.smoothOut.transform(_collapse.value);

  void hint() => _hint.forward(from: 0);

  /// The finger takes over from wherever the row is.
  void grab() {
    final here = offset;
    _hint.value = 0;
    _drag.value = here;
  }

  void dragBy(double distance) {
    _drag.value = (_drag.value + distance).clamp(double.negativeInfinity, 0);
  }

  /// What a row of [width] does when the finger leaves it at [velocity].
  RemoveStep stepAfter({required double width, required double velocity}) {
    if (offset < -width * _removeShare) return .remove;
    if (velocity < -_flick) return .open;
    if (velocity > _flick) return .close;

    return offset < -openWidth / 2 ? .open : .close;
  }

  void settle(Duration duration, {required bool isOpen}) {
    _drag.animateTo(
      isOpen ? -openWidth : 0,
      duration: duration,
      curve: AppCurves.softSpring,
    );
  }

  /// The row leaves to the left, and then the ones below close the gap.
  Future<void> leave({
    required double width,
    required Duration slide,
    required Duration collapse,
  }) async {
    grab();
    await _drag.animateTo(
      -width - _beyond,
      duration: slide,
      curve: AppCurves.smoothOut,
    );
    await _collapse.animateTo(1, duration: collapse);
  }

  /// Back in its place, for the next thing in this row.
  void reset() {
    _drag.value = 0;
    _collapse.value = 0;
  }

  void dispose() {
    _drag.dispose();
    _collapse.dispose();
    _hint.dispose();
  }
}

/// What happens to a row after a swipe.
enum RemoveStep { close, open, remove }
