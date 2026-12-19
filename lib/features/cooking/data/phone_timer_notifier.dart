import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/cooking/data/timer_notice_details.dart';
import 'package:mise/features/cooking/domain/timer_notifier.dart';
import 'package:timezone/timezone.dart' as tz;

/// Shows the timer with the phone's own notifications.
///
/// Android counts down by itself on the lock screen. On an iPhone only the
/// alarm is planned: a countdown there needs a Live Activity.
class PhoneTimerNotifier implements TimerNotifier {
  new({required this._texts, required this._clock});

  static final _log = Logger('PhoneTimerNotifier');

  /// The alarm has the same id as the countdown, so it takes its place.
  static const _id = 1;

  final AppLocalizations Function() _texts;
  final Clock _clock;
  final _plugin = FlutterLocalNotificationsPlugin();
  late final Future<void> _ready = _initialize();

  /// Grows with every call, so an older [show] notices that it is outdated.
  int _call = 0;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation();

  @override
  Future<NoticeAccess> show(TimerNotice notice) async {
    final call = ++_call;

    try {
      await _ready;
      final access = await _askAccess();
      if (access == .none || call != _call) return access;

      await _showCountdown(notice);
      await _planAlarm(notice, access);
      // Paused while this was working.
      if (call != _call) await _plugin.cancel(id: _id);

      return access;
    } on PlatformException catch (error) {
      _log.warning('Could not show the timer', error);

      return .none;
    }
  }

  @override
  Future<void> clear() async {
    _call++;

    try {
      await _ready;
      await _plugin.cancel(id: _id);
    } on PlatformException catch (error) {
      _log.warning('Could not clear the timer', error);
    }
  }

  @override
  Future<void> openExactSettings() async {
    try {
      await _android?.requestExactAlarmsPermission();
    } on PlatformException catch (error) {
      _log.warning('Could not open the settings', error);
    }
  }

  Future<void> _initialize() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_nush'),
        // The permission is asked when the first timer starts.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  Future<NoticeAccess> _askAccess() async {
    final android = _android;
    if (android != null) {
      final isAllowed = await android.requestNotificationsPermission();
      if (isAllowed != true) return .none;

      final isExact = await android.canScheduleExactNotifications();

      return isExact ?? false ? .exact : .inexact;
    }

    final isAllowed = await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, sound: true);

    return isAllowed ?? false ? .exact : .none;
  }

  Future<void> _showCountdown(TimerNotice notice) async {
    if (defaultTargetPlatform != .android) return;

    await _plugin.show(
      id: _id,
      title: notice.stepTitle,
      body: notice.recipeTitle,
      notificationDetails: countdownDetails(_texts(), notice.endsAt),
    );
  }

  Future<void> _planAlarm(TimerNotice notice, NoticeAccess access) async {
    // One second later, so an app in front can take the alarm back in time.
    final rings = notice.endsAt.add(const Duration(seconds: 1));
    if (!rings.isAfter(_clock())) return;

    final texts = _texts();
    await _plugin.zonedSchedule(
      id: _id,
      scheduledDate: tz.TZDateTime.from(rings, tz.UTC),
      title: texts.cookNoticeDone(notice.stepTitle),
      body: notice.recipeTitle,
      notificationDetails: alarmDetails(texts),
      androidScheduleMode: access == .exact
          ? .exactAllowWhileIdle
          : .inexactAllowWhileIdle,
    );
  }
}
