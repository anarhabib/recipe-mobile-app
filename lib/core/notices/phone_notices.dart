import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// The phone's notifications, set up once for every feature that uses them.
///
/// Each kind has its own [NoticeId], so one never takes another away.
abstract final class PhoneNotices {
  static final plugin = FlutterLocalNotificationsPlugin();

  static AndroidFlutterLocalNotificationsPlugin? get android =>
      plugin.resolvePlatformSpecificImplementation();

  /// Wait for it before anything else.
  static final Future<void> ready = plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_nush'),
      // The permission is asked when the user first needs it.
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );

  /// Asks to show notifications. The phone shows its question only until it
  /// is answered.
  static Future<bool> askPermission() async {
    final android = PhoneNotices.android;
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }

    final iPhone = plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();

    return await iPhone?.requestPermissions(alert: true, sound: true) ?? false;
  }
}

/// The numbers of our notifications. A new one with the same number takes
/// the old one's place.
abstract final class NoticeId {
  static const timer = 1;
  static const goalPassed = 2;
  static const foodJoke = 3;

  /// The first evening. The next ones count on from here.
  static const goalEvening = 10;
}
