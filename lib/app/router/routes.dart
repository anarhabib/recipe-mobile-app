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

  /// One recipe. Open it with `pushNamed`, giving the id in
  /// `pathParameters` and the `Recipe` as `extra` when you have it.
  recipe('/recipe/:id'),

  /// How to make for one recipe, step by step.
  cook('/recipe/:id/cook');

  new(this.path);

  final String path;
}
