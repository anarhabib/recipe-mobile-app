# seed

`recipes.json`: 6 kitchens, 106 recipes and 165 ingredients in three languages.
It is the source of `supabase/seed.sql` and isn't in the app.
`test/assets/seed/` checks it.

`ingredients.json`: 253 more ingredients that no recipe uses, one per line,
for the users' own meals. They are in the same database table, but the app
loads only the ones that recipes use. They have no `sold`. Instead of it:

- `usda_id`: the food in USDA SR Legacy that the numbers come from. Add an
  ingredient without numbers, run `tool/usda_values.dart`, and it fills them
  in, together with `usda_food`, the food's name.
- `approximate`: `true` when it is only a similar food (`SOURCES.md`).
- `assumed`: the values USDA doesn't have, where the worst case counts.

When a recipe starts to use one of them, move it to `recipes.json` and give it
a `sold`. An id is in only one of the two files.

## Allergens

Every ingredient in both files has them. An ingredient without `allergens` is
unknown, so the app must never call it safe.

- `allergens`: what the food always has, from the 14 that EU food labels name
  (`test/assets/seed/allergens_json_test.dart`). `[]` means none of them.
- `may_contain`: what only some brands or recipes of it have, such as gluten
  in ready stock. Left out when there is none.

Traces from a shared factory are not recorded.

## Shape

The file copies the Supabase tables in `docs/ROADMAP.md` (Data model), with
the same snake_case names, so one set of DTOs can read both.

- `version`: the format of this file. Raise it if the shape ever changes.
- `kitchens`: `id` (`az`, `it`, `jp`, `mx`, `tr`, `us`), `name` (the cuisine,
  as in "Azerbaijani · 75 min") and `short_name` (the label under a kitchen
  in the Discover selector, about 72 px wide).
- `ingredients`: `id`, `name`, `unit`, `grams_per_unit`, `color`, `icon`, and
  `calories_per_100g`, `protein`, `carbs`, `fat` and `fiber`, all per 100 g.
  For `docs/HEALTHY_FOOD.md` also `saturates`, `sugars` (all sugars) and
  `salt` per 100 g, and `food_group`, a `FoodGroup` code such as `pulse`.
- `recipes`: `id`, `kitchen_id`, `categories`, `title`, `time_minutes`,
  `difficulty`, `servings`, `diets`, `plate_colors`, then
  - `ingredients`: `ingredient_id` and `amount`, in the ingredient's `unit`,
    for the recipe's `servings`;
  - `steps`: `step_number`, `tag`, `title`, `text`, `timer_seconds` (or
    `null`) and `ingredient_ids` (the chips on the How to make screen).

## Rules

- Every text a user reads is `{"az": "…", "ru": "…", "en": "…"}`, all three
  filled in.
- `categories` are codes: `bowl`, `breakfast`, `fast-food`, `hearty`, `soup`
  and `sweets`. Fit is never stored: the app works it out from each recipe's
  nutrition, so it can't go stale when the numbers are corrected.
- `unit`, `difficulty` and `diets` are codes, not text. Their labels come
  from the ARB files, because units need plurals (1 лист, 2 листа, 5 листов).
- Amounts are easy to measure at home (Anar, 2026-12-28). A `piece`, `tbsp`,
  `sheet` or `clove` amount is whole, a half or a quarter (0.75, 1.5, 1.75),
  never 0.15 or 3.6. A `g` amount is a whole number of grams. Spices, salt and
  oil under 5 g stay as they are, and the text may say "a pinch" instead.
- `grams_per_unit` turns a count into grams for nutrition: one `sheet` of
  lavash is 50 g. It is 1 when the unit is `g`.
- Ids are lowercase with dashes (`shah-plov`). They appear in routes
  (`/recipe/shah-plov`) and Hero tags, so never change one.
- Nutrition values are real (rounded USDA-style figures), so a recipe's
  calories may differ from the illustrative numbers in `design/screens/`.
- `sold` says how the ingredient is sold, for the basket. `as` is `pack`,
  `weight`, `piece`, `bunch` or `never` (tap water). A pack also has `in`
  (`pack`, `jar` or `bottle`) and its usual `sizes`, in grams unless `unit` is
  `ml`, `piece` or `sheet`; then `grams_per_unit` is the weight of one. Every
  size has a source in `PACK_SIZES.md`. An ingredient without `sold` has no
  known size, and the basket shows only the amount needed.
- `icon` is an `IngredientIcon` code, such as `rice`. Its drawing is in
  `assets/icons/ingredients/`.
- Colors are `#RRGGBB` strings. They are data for the ingredient dots, and
  for the colored circle shown while a photo loads or when a recipe has none.
- `image` is the file name of the recipe's real photo, `<id>.jpg`. The
  original is in `assets/images/recipes/`. Every photo needs a row in
  `assets/images/recipes/CREDITS.md`, and a test checks both. The DTOs treat
  a missing `image` as `null`.
- Every recipe follows a source listed in `SOURCES.md`, with what we changed.
  New ingredients have their USDA id there too.
- Healthy is never stored either. For every new recipe, follow "Adding a
  recipe" in `docs/HEALTHY_FOOD.md`: the app decides from `saturates`,
  `sugars`, `salt` and `food_group`, and advises what to use less of.
- The order of `recipes` matters: the app shows them in this order, and the
  first dish of a category is its cover in Discover. So fit dishes and bowls
  come first, and menemen and lentil soup last.
