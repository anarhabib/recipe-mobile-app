/// What a notification about the day says. A short one has no body.
typedef GoalNotice = ({String title, String? body});

/// A [GoalNotice] for later.
typedef PlannedGoalNotice = ({DateTime at, GoalNotice notice});
