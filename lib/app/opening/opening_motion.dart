import 'package:flutter/animation.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';

/// The timing of the opening (animation 1): everything holds still for a
/// moment, then the olive shrinks, rises and sits down.
class OpeningMotion {
  new({required TickerProvider vsync, required bool isFirstStart})
    : _hold = isFirstStart
          ? AppDurations.openingHold
          : AppDurations.openingHoldShort {
    controller = AnimationController(vsync: vsync, duration: _total);
    shrink = CurvedAnimation(
      parent: controller,
      curve: Interval(
        _shrinkStart,
        _landing(_shrinkEnd),
        curve: AppCurves.morph,
      ),
    );
    rise = CurvedAnimation(
      parent: controller,
      curve: Interval(_landing(_riseStart), 1, curve: AppCurves.settle),
    );
  }

  final Duration _hold;
  late final AnimationController controller;

  /// The olive's size, from the whole screen to the badge.
  late final CurvedAnimation shrink;

  /// The olive's place, from the middle of the screen to the badge. It goes
  /// a little past 1 and comes back.
  late final CurvedAnimation rise;

  /// Parts of the landing: the olive is mostly small before it rises, and
  /// the two overlap so it never stops in between.
  static const _shrinkEnd = 0.6;
  static const _riseStart = 0.25;

  /// The screen below comes in when this share of the landing is over.
  static const _revealAt = 0.5;

  Duration get _total => _hold + AppDurations.openingLand;

  double get _shrinkStart => _share(_hold);

  bool get isShrinking => controller.value >= _shrinkStart;

  bool get isRevealing => controller.value >= _landing(_revealAt);

  /// A [share] of the landing, as a share of the whole opening.
  double _landing(double share) => _shrinkStart + (1 - _shrinkStart) * share;

  double _share(Duration time) => time.inMicroseconds / _total.inMicroseconds;

  void dispose() {
    shrink.dispose();
    rise.dispose();
    controller.dispose();
  }
}
