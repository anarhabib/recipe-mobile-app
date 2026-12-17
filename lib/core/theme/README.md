# theme

How the app looks: colors, text styles, spacing, corner radii and shadows.
`app_theme.dart` builds Flutter's `ThemeData` from them.

The values come from `docs/DESIGN.md` §1–3. Widgets use these names and never
write a color or size themselves.

`app_palette.dart` holds the colors that Material's own color list has no place
for. `app_food_colors.dart` is only for drawing food.
