# router

Moving between screens, with `go_router`.

- `routes.dart`: the `AppRoute` enum, one value per screen with its path.
- `app_router.dart`: which screen each path opens.
- `shell_scaffold.dart`: the floating bottom nav around the 4 tabs.

Never type a path string in a widget. Use `routes.dart`.
