# router

Moving between screens, with `go_router`.

- `routes.dart`: the `AppRoute` enum, one value per screen with its path.
- `app_router.dart`: which screen each path opens.
- `recipe_page.dart`: how Recipe detail opens: a fade while the dish photo
  flies over from the Discover card.
- `shell_scaffold.dart`: the frame around the 4 tabs: the shared mesh
  gradient behind them (`MeshBackground`) and the floating glass tab bar.
- `glass_tab_bar.dart`: the bar of tab circles and the Search circle, and
  the search morph between them. Its parts are the `nav_*.dart` files
  (`nav_bar`, `nav_tab`, `nav_active_circle`, `nav_search`,
  `nav_search_field`, `nav_fade`); sizes are in `nav_layout.dart`.

Never type a path string in a widget. Use `routes.dart`.
