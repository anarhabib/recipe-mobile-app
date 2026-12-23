import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';

/// Milliseconds: wait, buzz, pause, buzz, pause, buzz. The same as in
/// `TimerAlarm.kt`.
const _buzz = [0, 500, 250, 500, 250, 500];

/// The quiet card that counts down to [endsAt]. Android moves the numbers by
/// itself, also when the app is paused.
NotificationDetails countdownDetails(AppLocalizations texts, DateTime endsAt) {
  return NotificationDetails(
    android: AndroidNotificationDetails(
      'cook_timer',
      texts.cookNoticeTimerChannel,
      category: .stopwatch,
      // Readable on the lock screen: a recipe is no secret.
      visibility: .public,
      color: AppColors.olive,
      playSound: false,
      enableVibration: false,
      ongoing: true,
      autoCancel: false,
      onlyAlertOnce: true,
      // Android 16 and newer give it a larger place and a status bar chip.
      requestPromotedOngoing: true,
      when: endsAt.millisecondsSinceEpoch,
      usesChronometer: true,
      chronometerCountDown: true,
    ),
  );
}

/// The card that rings and buzzes when the time is up.
NotificationDetails alarmDetails(AppLocalizations texts) {
  return NotificationDetails(
    android: AndroidNotificationDetails(
      'cook_alarm',
      texts.cookNoticeAlarmChannel,
      importance: .max,
      priority: .high,
      category: .alarm,
      visibility: .public,
      color: AppColors.olive,
      vibrationPattern: Int64List.fromList(_buzz),
    ),
    iOS: const DarwinNotificationDetails(interruptionLevel: .timeSensitive),
  );
}
