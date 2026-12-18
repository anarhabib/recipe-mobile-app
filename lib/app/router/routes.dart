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

  /// Every recipe of one `MealCategory`, by its name. For world kitchens,
  /// give the kitchen's id as the query parameter `kitchen`.
  category('/category/:category'),

  /// One recipe. Open it with `pushNamed`, giving the id in
  /// `pathParameters` and the `Recipe` as `extra` when you have it.
  recipe('/recipe/:id'),

  /// How to make for one recipe, step by step.
  cook('/recipe/:id/cook');

  new(this.path);

  final String path;
}
