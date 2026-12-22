import 'package:mise/features/nutrition/domain/entities/goal_notice.dart';
import 'package:mise/features/nutrition/domain/goal_notifier.dart';

/// Remembers what the phone would show. [isAllowed] is the user's answer.
class FakeGoalNotifier implements GoalNotifier {
  new({this.isAllowed = true});

  bool isAllowed;
  int asked = 0;
  final List<GoalNotice> shown = [];
  final List<GoalNotice> jokes = [];
  List<PlannedGoalNotice> planned = [];

  @override
  Future<bool> askPermission() async {
    asked++;

    return isAllowed;
  }

  @override
  Future<void> show(GoalNotice notice) async => shown.add(notice);

  @override
  Future<void> joke(GoalNotice joke) async => jokes.add(joke);

  @override
  Future<void> plan(List<PlannedGoalNotice> notices) async {
    planned = notices;
  }
}
