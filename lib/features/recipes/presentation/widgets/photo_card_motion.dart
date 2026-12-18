import 'package:flutter/animation.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';

/// The timing of a photo card's entrance (animation 7). One controller runs
/// three parts that overlap: the card opens, its photo settles, and the
/// numbers pill follows. Each next card in the column starts a little later.
class PhotoCardMotion {
  new({required TickerProvider vsync, required int index})
    : _delay = AppDurations.cardStagger * index {
    _controller = AnimationController(vsync: vsync, duration: _total);
    card = _part(Duration.zero, AppDurations.cardReveal);
    photo = _part(Duration.zero, AppDurations.cardPhotoSettle);
    pill = _part(AppDurations.cardPillDelay, AppDurations.cardPill);
  }

  final Duration _delay;
  late final AnimationController _controller;

  late final CurvedAnimation card;
  late final CurvedAnimation photo;
  late final CurvedAnimation pill;

  Duration get _total => _delay + AppDurations.cardPhotoSettle;

  /// Plays the entrance once. With [still] it jumps to the end, for people
  /// who turned animations off.
  void start({required bool still}) {
    if (_controller.isAnimating || _controller.isCompleted) return;

    if (still) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  void dispose() {
    card.dispose();
    photo.dispose();
    pill.dispose();
    _controller.dispose();
  }

  /// The slice of the whole entrance that starts after [wait] and lasts
  /// [length], as 0 to 1.
  CurvedAnimation _part(Duration wait, Duration length) {
    final start = _delay + wait;

    return CurvedAnimation(
      parent: _controller,
      curve: Interval(
        _share(start),
        _share(start + length),
        curve: AppCurves.smoothOut,
      ),
    );
  }

  double _share(Duration time) => time.inMicroseconds / _total.inMicroseconds;
}
