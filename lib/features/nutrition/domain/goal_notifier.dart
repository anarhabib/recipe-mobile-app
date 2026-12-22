import 'package:mise/features/nutrition/domain/entities/goal_notice.dart';

/// Tells the user about their goal and their meals with the phone's
/// notifications.
abstract interface class GoalNotifier {
  /// Asks for permission. False when the user doesn't allow it.
  Future<bool> askPermission();

  /// Shows [notice] now.
  Future<void> show(GoalNotice notice);

  /// Shows the day's [joke] about a meal now.
  Future<void> joke(GoalNotice joke);

  /// Plans [notices], and forgets the ones that were planned before.
  Future<void> plan(List<PlannedGoalNotice> notices);
}
