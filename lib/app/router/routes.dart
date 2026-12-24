/// Every screen the router can open, with its path.
///
/// Widgets never type a path. They use a value from here, such as
/// `AppRoute.diary.path`. The route's name for `goNamed` is the value's own
/// name, such as `AppRoute.diary.name`.
///
/// Full-screen routes open above the tab bar.
enum AppRoute {
  welcome('/welcome'),
  discover('/'),
  diary('/diary'),
  basket('/basket'),
  profile('/profile'),

  /// Who took the dish photos. Open it with `pushNamed` from Profile.
  photoCredits('/profile/photo-credits'),

  /// The saved recipes. Open it with `pushNamed` from Profile.
  favorites('/profile/favorites'),

  /// The ingredients at home. Open it with `pushNamed` from Profile.
  pantry('/profile/pantry'),

  /// What the user doesn't want to eat. Open it with `pushNamed` from
  /// Profile.
  foodPreferences('/profile/food'),

  /// The goals for a day. Open it with `pushNamed` from Profile.
  goals('/profile/goals'),

  /// The user's body and aim, to work out the goals from. After Welcome,
  /// give it the query parameter [firstStart].
  body('/profile/goals/body'),

  /// Logging in, signing up and asking for a new password.
  signIn('/profile/sign-in'),

  /// Where the user picks their `@name`, once.
  pickHandle('/profile/name'),

  /// A new password, after the link in the "forgot password" email.
  newPassword('/profile/new-password'),

  /// Who is signed in, with logging out and deleting the account.
  account('/profile/account'),

  /// Putting a meal together from ingredients. To change a saved one, give
  /// its id as the query parameter [ownMealId]; to plan a new one instead
  /// of logging it, give the day as [ownMealPlanDay].
  ownMeal('/own-meal'),

  /// The recipes the user wrote. Open it with `pushNamed` from Profile.
  ownRecipes('/profile/recipes'),

  /// Finding friends, and the people the user follows. Open it with
  /// `pushNamed` from Profile.
  friends('/profile/friends'),

  /// The user's family and its recipes. Open it with `pushNamed` from
  /// Profile.
  family('/profile/family'),

  /// The same page from an invite link, which asks to join with the code.
  familyJoin('/family/join/:code'),

  /// The public profile of one user, by their `@name` without the @. Open it
  /// with `openAuthor`.
  author('/u/:handle'),

  /// Writing a recipe. To change a saved one, give its id as the query
  /// parameter [ownRecipeId]. Gives true when the recipe was deleted. A new
  /// remix comes from `openRemix`, as an `OwnRecipe` in `extra`.
  ownRecipe('/own-recipe'),

  /// Calories from a photo of the plate. Open it with `pushNamed` from the
  /// Diary.
  platePhoto('/plate-photo'),

  /// My pantry from a photo of the fridge.
  fridgePhoto('/profile/pantry/photo'),

  /// A meal idea from what is at home. Open it with `pushNamed` from
  /// Discover.
  pantryIdea('/pantry-idea'),

  /// The automatic week menu, made for the saved choices.
  weekMenu('/week-menu'),

  /// Every recipe of one `MealCategory`, by its name. For world kitchens,
  /// give the kitchen's id as the query parameter `kitchen`.
  category('/category/:category'),

  /// One recipe. Open it with `pushNamed`, giving the id in
  /// `pathParameters` and the `Recipe` as `extra` when you have it.
  recipe('/recipe/:id'),

  /// How to make for one recipe, step by step.
  cook('/recipe/:id/cook'),

  /// After the last step: "Enjoy your meal!" and sharing the story card.
  cooked('/recipe/:id/cooked'),

  /// The photos of the people who cooked one recipe. The one with the id in
  /// the query parameter [firstPost] comes first.
  cooks('/recipe/:id/cooks'),

  /// Sharing the "try this" story card of one recipe.
  shareRecipe('/recipe/:id/share'),

  /// Sharing the "today's result" story card of one day, as `yyyy-mm-dd`.
  shareDay('/share/day/:day');

  new(this.path);

  final String path;

  static const firstStart = 'first';

  /// The query parameter of [cooks] with a photo's id.
  static const firstPost = 'post';

  /// The query parameter of [ownMeal] with the meal's id.
  static const ownMealId = 'id';

  /// The query parameter of [ownRecipe] with the recipe's id.
  static const ownRecipeId = 'id';

  /// The query parameter of [ownMeal] with the day to plan it on, as
  /// `yyyy-mm-dd`.
  static const ownMealPlanDay = 'plan';

  /// The last part of [searchPath].
  static const searchSegment = 'search';

  /// Search over this tab, such as `/diary/search`. Only the 4 tabs have it.
  ///
  /// It is a page inside the tab, under the tab bar. Back closes it, and so
  /// does going to any other path.
  String get searchPath =>
      path.endsWith('/') ? '$path$searchSegment' : '$path/$searchSegment';

  /// Whether [path] is the [searchPath] of a tab.
  static bool isSearch(String path) => path.endsWith('/$searchSegment');
}
