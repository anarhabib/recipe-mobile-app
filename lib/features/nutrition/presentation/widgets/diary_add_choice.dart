// A sealed class and its kinds must be in one file, like `Failure`.

/// What the user picked on the Add sheet.
sealed class DiaryAddChoice {
  const new();
}

/// Pick a dish on Discover.
class AddFromRecipes extends DiaryAddChoice {
  const new();
}

/// Log a single food eaten between meals.
class AddSnack extends DiaryAddChoice {
  const new();
}

/// Put a new meal together.
class AddNewOwnMeal extends DiaryAddChoice {
  const new();
}

/// Take a photo of the plate.
class AddFromPhoto extends DiaryAddChoice {
  const new();
}

/// Open a saved own meal, to change it.
class OpenOwnMeal extends DiaryAddChoice {
  const new(this.id);

  final String id;
}

/// Plan a saved own meal: the Diary asks when.
class PlanOwnMeal extends DiaryAddChoice {
  const new(this.id);

  final String id;
}
