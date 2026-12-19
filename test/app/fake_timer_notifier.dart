import 'package:mise/features/cooking/domain/timer_notifier.dart';

/// Remembers what the phone would show. [access] is what the user allows.
class FakeTimerNotifier implements TimerNotifier {
  new({this.access = .none});

  NoticeAccess access;

  /// The countdown on the lock screen now, or null.
  TimerNotice? shown;
  int settingsOpened = 0;

  @override
  Future<NoticeAccess> show(TimerNotice notice) async {
    if (access != .none) shown = notice;

    return access;
  }

  @override
  Future<void> clear() async => shown = null;

  @override
  Future<void> openExactSettings() async => settingsOpened++;
}
