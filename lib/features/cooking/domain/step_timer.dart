import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_timer.freezed.dart';

/// Where a step's countdown is.
enum StepTimerStatus { ready, running, paused, done }

/// The countdown of one cooking step.
///
/// While it runs it remembers when it [endsAt], and [tick] looks at the time
/// again. So it stays right when the phone pauses the app in the background.
/// Somebody else calls [tick] and gives the time, which keeps it plain Dart:
/// a test can run 30 minutes in a moment.
@freezed
abstract class StepTimer with _$StepTimer {
  const factory({
    required Duration total,
    required Duration left,
    @Default(StepTimerStatus.ready) StepTimerStatus status,

    /// When the time is up. Null unless the timer runs.
    DateTime? endsAt,
  }) = _StepTimer;

  const new _();

  /// A full timer that hasn't started.
  factory ready(Duration total) => StepTimer(total: total, left: total);

  bool get isRunning => status == StepTimerStatus.running;

  bool get isDone => status == StepTimerStatus.done;

  /// How much of the time has passed, from 0 to 1.
  double get progress {
    if (total <= Duration.zero) return 1;

    return 1 - left.inMilliseconds / total.inMilliseconds;
  }

  /// Starts or continues the countdown. A finished timer starts again.
  StepTimer start(DateTime now) {
    final time = isDone ? total : left;

    return copyWith(
      left: time,
      status: StepTimerStatus.running,
      endsAt: now.add(time),
    );
  }

  /// Stops at the time left [now]. Too late for a pause means it is done.
  StepTimer pause(DateTime now) {
    final current = tick(now);
    if (!current.isRunning) return current;

    return current.copyWith(status: StepTimerStatus.paused, endsAt: null);
  }

  /// Looks at the time again. Only a running timer counts down.
  StepTimer tick(DateTime now) {
    final end = endsAt;
    if (!isRunning || end == null) return this;

    final newLeft = _wholeSeconds(end.difference(now));
    if (newLeft <= Duration.zero) {
      return copyWith(
        left: Duration.zero,
        status: StepTimerStatus.done,
        endsAt: null,
      );
    }

    return copyWith(left: newLeft);
  }

  /// The nearest second. The app never looks at the time exactly once a
  /// second, and without rounding the clock would sometimes skip a number.
  static Duration _wholeSeconds(Duration time) {
    final seconds = time.inMilliseconds / Duration.millisecondsPerSecond;

    return Duration(seconds: seconds.round());
  }
}
