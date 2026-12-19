/// What the phone shows about a running step timer.
typedef TimerNotice = ({DateTime endsAt, String stepTitle, String recipeTitle});

/// How well the phone will tell that the time is up.
enum NoticeAccess {
  /// The user doesn't allow notifications.
  none,

  /// The phone may ring some minutes late to save battery.
  inexact,

  /// The phone rings on time, also when it is locked.
  exact,
}

/// Shows the running timer outside the app, also on the lock screen, and
/// lets the phone ring when the time is up, even if the app is closed.
abstract interface class TimerNotifier {
  /// Shows the countdown and plans the alarm. Asks for permission the first
  /// time.
  Future<NoticeAccess> show(TimerNotice notice);

  /// Takes the countdown away and forgets the alarm.
  Future<void> clear();

  /// Opens the phone's settings page where the user allows exact alarms.
  Future<void> openExactSettings();
}
