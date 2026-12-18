# router

Moving between screens, with `go_router`.

- `routes.dart`: the `AppRoute` enum, one value per screen with its path.
- `app_router.dart`: which screen each path opens.
- `recipe_page.dart`: how Recipe detail opens: a fade while the dish photo
  flies over from the Discover card.
- `shell_scaffold.dart`: the frame around the 4 tabs: the color circles
  behind them (`shell_backdrop.dart`) and the floating glass tab bar.
- `glass_tab_bar.dart`: the tab pill and the Search button, and the search
  morph between them. Its parts are the `nav_*.dart` files; sizes are in
  `nav_layout.dart`.

Never type a path string in a widget. Use `routes.dart`.
