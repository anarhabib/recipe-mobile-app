/// What a notification about the day's calories says.
typedef GoalNotice = ({String title, String body});

/// A [GoalNotice] for later.
typedef PlannedGoalNotice = ({DateTime at, GoalNotice notice});
