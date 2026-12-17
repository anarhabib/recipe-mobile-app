/// Every screen the router can open, with its path.
///
/// Widgets never type a path. They use a value from here, such as
/// `AppRoute.diary.path`. The route's name for `goNamed` is the value's own
/// name, such as `AppRoute.diary.name`.
///
/// Full-screen routes (Recipe detail, How to make) are added in the tasks
/// that build those screens.
enum AppRoute {
  welcome('/welcome'),
  discover('/'),
  diary('/diary'),
  basket('/basket'),
  profile('/profile');

  new(this.path);

  final String path;
}
