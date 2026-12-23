import 'dart:async';

import 'package:nush/features/cooking/domain/timer_notifier.dart';

/// Decides who rings when a step's time is up: the app or the phone.
///
/// In front the app rings by itself. In the background the phone does it
/// with a notification, so the cook never hears both.
class StepAlarm {
  new({required this._notifier, required this._ring});

  /// Looking at the clock later than this after the end means that the app
  /// was paused, and the phone has already rung.
  static const _late = Duration(seconds: 3);

  final TimerNotifier _notifier;
  final Future<void> Function() _ring;

  TimerNotice? _notice;
  NoticeAccess _access = .none;

  /// The timer runs: shows [notice] outside the app.
  Future<NoticeAccess> start(TimerNotice notice) async {
    _notice = notice;
    _access = .none;
    final access = await _notifier.show(notice);
    // Another timer may have started, or this one stopped, meanwhile.
    if (_notice == notice) _access = access;

    return access;
  }

  /// The timer was paused or left.
  void stop() {
    if (_notice == null) return;

    _notice = null;
    unawaited(_notifier.clear());
  }

  /// The timer reached zero, seen at [now].
  void finish({required DateTime now, required bool isInFront}) {
    final endsAt = _notice?.endsAt ?? now;
    final isLate = now.difference(endsAt) > _late;
    final phoneRings = _access == .exact && (!isInFront || isLate);

    if (!phoneRings) unawaited(_ring());
    // In the background the phone's notification must stay.
    if (isInFront) stop();
  }

  /// Plans the alarm again after the user came back, in case they have just
  /// allowed exact alarms.
  Future<void> refresh() async {
    final notice = _notice;
    if (notice == null || _access != .inexact) return;

    await start(notice);
  }
}
