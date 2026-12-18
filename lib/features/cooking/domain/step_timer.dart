import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_timer.freezed.dart';

/// Where a step's countdown is.
enum StepTimerStatus { ready, running, paused, done }

/// The countdown of one cooking step.
///
/// It only does the counting: somebody else calls [tick] once a second. That
/// keeps it plain Dart, so a test can run 30 minutes in a moment.
@freezed
abstract class StepTimer with _$StepTimer {
  const factory({
    required Duration total,
    required Duration left,
    @Default(StepTimerStatus.ready) StepTimerStatus status,
  }) = _StepTimer;

  const new _();

  /// A full timer that hasn't started.
  factory ready(Duration total) => StepTimer(total: total, left: total);

  static const _second = Duration(seconds: 1);

  bool get isRunning => status == StepTimerStatus.running;

  bool get isDone => status == StepTimerStatus.done;

  /// How much of the time has passed, from 0 to 1.
  double get progress {
    if (total <= Duration.zero) return 1;

    return 1 - left.inMilliseconds / total.inMilliseconds;
  }

  /// Starts or continues the countdown. A finished timer starts again.
  StepTimer start() {
    return copyWith(
      left: isDone ? total : left,
      status: StepTimerStatus.running,
    );
  }

  StepTimer pause() {
    if (!isRunning) return this;

    return copyWith(status: StepTimerStatus.paused);
  }

  /// One second passed. Only a running timer counts down.
  StepTimer tick() {
    if (!isRunning) return this;
    if (left <= _second) {
      return copyWith(left: Duration.zero, status: StepTimerStatus.done);
    }

    return copyWith(left: left - _second);
  }
}
