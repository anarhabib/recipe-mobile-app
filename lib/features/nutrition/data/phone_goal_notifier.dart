import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/notices/phone_notices.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/features/nutrition/domain/entities/goal_notice.dart';
import 'package:nush/features/nutrition/domain/goal_notifier.dart';
import 'package:timezone/timezone.dart' as tz;

/// Shows the goal's notices with the phone's own notifications.
class PhoneGoalNotifier implements GoalNotifier {
  new({required this._texts});

  static final _log = Logger('PhoneGoalNotifier');

  /// How many evenings can be planned at most.
  static const _evenings = 2;

  final AppLocalizations Function() _texts;

  /// One after another, so an older plan never overwrites a newer one.
  Future<void> _last = Future.value();

  @override
  Future<bool> askPermission() async {
    try {
      await PhoneNotices.ready;

      return await PhoneNotices.askPermission();
    } on PlatformException catch (error) {
      _log.warning('Could not ask for notifications', error);

      return false;
    }
  }

  @override
  Future<void> show(GoalNotice notice) {
    return _show(NoticeId.goalPassed, notice);
  }

  @override
  Future<void> joke(GoalNotice joke) => _show(NoticeId.foodJoke, joke);

  Future<void> _show(int id, GoalNotice notice) {
    return _next(
      () => PhoneNotices.plugin.show(
        id: id,
        title: notice.title,
        body: notice.body,
        notificationDetails: _details,
      ),
    );
  }

  @override
  Future<void> plan(List<PlannedGoalNotice> notices) {
    return _next(() async {
      for (var index = 0; index < _evenings; index++) {
        await PhoneNotices.plugin.cancel(id: NoticeId.goalEvening + index);
      }
      for (final (index, (:at, :notice)) in notices.take(_evenings).indexed) {
        await PhoneNotices.plugin.zonedSchedule(
          id: NoticeId.goalEvening + index,
          scheduledDate: tz.TZDateTime.from(at, tz.UTC),
          title: notice.title,
          body: notice.body,
          notificationDetails: _details,
          // Some minutes late is fine, and needs no extra permission.
          androidScheduleMode: .inexactAllowWhileIdle,
        );
      }
    });
  }

  Future<void> _next(Future<void> Function() work) {
    return _last = _last.then((_) async {
      try {
        await PhoneNotices.ready;
        await work();
      } on PlatformException catch (error) {
        _log.warning('Could not change the goal notices', error);
      }
    });
  }

  NotificationDetails get _details {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_goals',
        _texts().goals,
        // What someone eats is private, so a locked screen hides it.
        visibility: .private,
        color: AppColors.olive,
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }
}
