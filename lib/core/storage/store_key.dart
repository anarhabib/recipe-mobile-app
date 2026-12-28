/// Everything the app saves on the phone, one value per key.
///
/// The value's own name is the key in storage. Renaming one makes the app
/// forget what was saved under the old name.
enum StoreKey {
  /// The language code, such as `ru`.
  language,

  /// Whether Welcome was finished once.
  welcomeSeen,

  /// The shopping basket, as JSON.
  basket,

  /// The ids of the favorite recipes, newest first, as a JSON list.
  favorites,

  /// Whether the user has swiped a recipe card once.
  swipeLearned,

  /// Whether the user has swiped a row to the left once.
  removeLearned,

  /// Whether only healthy dishes are offered.
  healthyOnly,

  /// The allergens and ingredients the user doesn't want, as JSON. Never
  /// leaves the phone.
  foodPreferences,

  /// Every meal in the diary, oldest first, as JSON.
  mealLogs,

  /// The meals the user put together, newest first, as JSON.
  ownMeals,

  /// The recipes the user wrote, newest first, as JSON.
  ownRecipes,

  /// What the people the user follows have shared, newest first, as JSON.
  friendRecipes,

  /// The file names of own recipe photos the account has, and of the ones
  /// still to delete there, as JSON lists.
  sentOwnPhotos,
  droppedOwnPhotos,

  /// The planned meals, in the diary's JSON shape.
  mealPlan,

  /// What the user last chose for the week menu, as JSON.
  menuChoices,

  /// The ids of the ingredients at home, as a JSON list.
  pantry,

  /// What the user typed into the basket, newest first, as JSON.
  ownItems,

  /// The goals for a day that aren't standard, as JSON.
  dailyGoals,

  /// Whether the phone tells about the calorie goal.
  goalNotices,

  /// The last days of the weeks in which the goal was always reached, as a
  /// JSON list.
  goalWeeks,

  /// The user's height, weight and so on, as JSON. Never leaves the phone.
  bodyProfile,

  /// Whether the app has asked once for exact timer alarms.
  exactAlarmAsked,

  /// The last recipes from the server, as JSON. Replaced when they change.
  recipeCatalog,

  /// The steps of the last opened recipes, as JSON. Limited in number.
  recipeSteps,

  /// The last feature switches from the server, as JSON.
  featureFlags,

  /// The signed-in user's profile, as JSON. Empty when nobody is signed in.
  userProfile,

  /// What the account had at the last sync, one key per list, as JSON with
  /// the user's id. Empty after the account was deleted.
  syncedFavorites,
  syncedPantry,
  syncedBasket,
  syncedOwnItems,
  syncedMeals,
  syncedMealPlan,
  syncedGoals,
  syncedOwnMeals,
  syncedOwnRecipes,

  /// The dishes suggested for a day, as JSON.
  todayPicks,
}
