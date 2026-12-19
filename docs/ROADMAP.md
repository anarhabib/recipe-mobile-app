# Nush: product roadmap (Flutter)

A copy of the roadmap doc (https://claude.ai/artifact/JCWgRKaTQe6Y91vS3m2NYL), updated to match the finished design. Where they differ, `docs/DESIGN.md` wins for anything visual, and `docs/ARCHITECTURE.md` wins for code structure.

## Overview

A Flutter app for Android and iOS where people browse recipes from many world kitchens, cook them step by step, track their nutrition, and later order the ingredients from Wolt Market. Anar is learning Flutter while building it, so every phase pairs a product goal with a Flutter skill, and every piece of code is explained line by line.

- **Who it is for:** home cooks who want ideas from different cuisines and care about what they eat.
- **Languages:** Azerbaijani (main), Russian and English, from the first version.
- **Goal 1:** browse and search recipes by **meal category** (bowls, fit meals, breakfast, hearty dishes) and, as one of the choices, by **world kitchen** (Azerbaijani, Turkish, Italian, Mexican, Hawaiian and more).
- **Goal 2:** organize food and nutrition: calories, protein, carbs and fat per recipe, logged into a daily diary and a weekly plan.
- **Goal 3 (most important, built last):** turn a recipe into a basket and order the ingredients from a market. This waits for a market partner or a public ordering API.

## Core features

| Feature | What the user can do | Release |
|---|---|---|
| Recipe browsing | See recipes by meal category (Kasalar, Fit, Səhər, Doyumlu), or pick Mətbəxlər to browse by world kitchen; with photo, time and calories | MVP |
| Search and filters | Search by name or ingredient; filter by category, kitchen, calories and diet (vegetarian, halal, gluten-free) | MVP |
| Recipe detail | Ingredients with amounts, a servings stepper that rescales amounts, and the ingredients you already have marked | MVP |
| How to make (cooking mode) | One step per screen with large text, swipe or tap to the next step, a timer per step, the screen kept on while cooking | MVP |
| Nutrition per recipe | Calories, protein, carbs and fat per serving | MVP |
| Nutrition diary | Log meals and see daily rings against a goal | MVP |
| My own meals | Add a meal that isn't in the app: name it, pick its ingredients and amounts, and the app calculates calories, protein, carbs and fat. Log it in the diary and use it again | v1.1 |
| Favorites | Save recipes; works offline | MVP |
| My pantry | Add ingredients you have at home; they are left out of what to buy | MVP |
| What can I cook? | See the recipes you can make with what is at home, or with only a few things missing | MVP |
| Basket (shopping list) | Add a recipe's missing ingredients, see what to buy in real pack sizes, tick them off, add your own items and share the list | MVP |
| Account | Sign up and log in so data syncs across phones | v1.1 |
| Meal planner | Put recipes on days of the week; see daily totals against a goal | v1.1 |
| Nutrition goals | Set daily calorie and macro targets | v1.1 |
| Step videos | Short clips for hard steps in cooking mode | v1.2 |
| Merged shopping list | Combine planned meals into one list, minus the pantry | v1.2 |
| Ingredient ordering | Send the basket (without pantry items) to a market and pay | v2.0, after a partner deal |

The basket is the bridge to ordering. Once it exists, ordering is just "send this basket to a market", so nothing has to be rebuilt.

## Screens (final, from the design)

The bottom nav is a frosted glass pill with 4 icon-only tabs (**Discover**, **Diary**, **Basket** and **Profile**), plus a separate round **Search** button that turns into a search field. Every screen uses the frosted glass look (DESIGN.md §1b–1c). The planner becomes part of Diary in v1.1.

1. **Welcome / onboarding** (`design/screens/Main.dc.html`): splash, then the welcome screen with an AZ / RU / EN switch; later, diet and calorie goal questions.
2. **Discover** (`Home.dc.html`, changed in DESIGN.md §5): greeting, meal category selector (the last choice, Mətbəxlər, opens a row of world kitchens), the category's recipes as a deck to swipe (right saves, left skips), and *See all*.
3. **Recipe detail** (`Recipe.dc.html`): plate, servings stepper, macros, ingredients checklist, *How to make*, *Add to basket*.
4. **How to make** (`Cook.dc.html`): step-by-step cooking mode with timers.
5. **Nutrition diary** (`Nutrition.dc.html`): week strip, rings, meals.
6. **Basket** (`Basket.dc.html`): grouped shopping list and the Wolt Market order card ("Tezliklə" until Phase 7).
7. **Profile** (no HTML; DESIGN.md §5): language, favorites and photo credits now; My pantry, goals and settings later.

## Data model (Supabase tables)

| Table | Main fields |
|---|---|
| kitchens | id, name, short_name, image |
| recipes | id, kitchen_id, categories (`bowl`, `breakfast`, `hearty`, `soup`; *fit* is calculated, not stored), title, image, time_minutes, difficulty (`easy`, `medium`, `hard`), servings, diets (`halal`, `vegetarian`, `gluten_free`), plate_colors |
| recipe_steps | recipe_id, step_number, tag, title, text, image, video_url (later), timer_seconds (optional), ingredient_ids |
| ingredients | id, name, unit (`g`, `piece`, `sheet`, `tbsp`, `clove`), grams_per_unit, calories_per_100g, protein, carbs, fat, fiber (all per 100 g), color, icon (a code such as `rice`), sold (how a market sells it, see `assets/seed/README.md`) |
| recipe_ingredients | recipe_id, ingredient_id, amount |
| users | id, name, daily_calorie_goal, diet |
| favorites | user_id, recipe_id |
| pantry_items | user_id, ingredient_id, amount (optional), added_at |
| custom_meals | id, user_id, name (one language, as typed), servings |
| custom_meal_ingredients | custom_meal_id, ingredient_id, amount |
| meal_logs | user_id, date, meal (breakfast, lunch, dinner, snack), recipe_id or custom_meal_id, servings |
| meal_plans | user_id, date, meal, recipe_id, servings |
| basket_items | user_id, ingredient_id, recipe_id, amount, checked |

A recipe's nutrition is calculated from its ingredients, so one table of ingredient nutrition feeds every recipe. The same ingredient list later maps to market products.

Every text a user reads in these tables (names, titles, step tags and texts) is stored in all three languages. Units, difficulty and diets are stored as fixed codes, and their labels live in the ARB files. See `docs/ARCHITECTURE.md` §12.

## Roadmap, step by step

There are 8 phases, about 19 weeks at roughly 10 hours a week. Each phase ends with something that runs on your phone and a list of Flutter skills you now know. Week counts are estimates.

### Phase 0: Setup and Dart basics (weeks 1–2)
- [x] Install the Flutter SDK, the Android SDK and emulator, and VS Code with the Flutter and Dart extensions.
- [x] `flutter create --org com.mise --project-name mise --platforms android,ios .`, then run it on the emulator.
- [x] Copy this package into the project (`CLAUDE.md`, `docs/`, `design/`).
- [x] Create a GitHub repo and make the first commit.

You learn: Dart variables, types, functions, classes, lists and maps, null safety, `async`/`await`; the project layout (`lib/`, `pubspec.yaml`); hot reload.

### Phase 1: Design ✅ done
The design is finished as an interactive canvas: https://claude.ai/artifact/3fxSCf2mJEFb5w4gNyqUtM. See `docs/DESIGN.md`.

You learn: how the design's cards, chips, pills and nav map to Flutter widgets.

### Phase 2: Foundation and static UI with fake data (weeks 3–6)
Do one task per session, in this order. A big screen may take more than one session; `docs/PROGRESS.md` says where it stopped.

Foundation:
- [x] **2.1 Packages and lints:** app packages, developer tools, `analysis_options.yaml` with `very_good_analysis`.
- [x] **2.2 Folder skeleton:** the folders from ARCHITECTURE.md §3, and what lives where.
- [x] **2.3 Theme tokens:** `lib/core/theme/` (colors, typography, spacing and radii, shadows, theme) and the two bundled fonts.
- [x] **2.4 Motion tokens:** `lib/core/motion/` (curves, durations, reduced motion).
- [x] **2.5 App start:** `main.dart`, `bootstrap.dart`, `app/app.dart`, the three ARB files, and the app language, which starts as Azerbaijani. The counter demo goes away.
- [x] **2.6 Router and bottom nav:** `routes.dart`, `app_router.dart`, `shell_scaffold.dart`, and 4 placeholder tabs.
- [x] **2.7 Seed data:** `assets/seed/recipes.json` with 5 kitchens and about 10 recipes. Shah plov has the 8 ingredients and 6 timed steps from the design. All texts are in three languages.
- [x] **2.8 Recipe data layer:** entities, `LocalizedText`, DTOs, `Result<T>` and `FakeRecipeRepository`, with unit tests.

Screens, each with its animations from DESIGN.md §4, its shared widgets and a widget test:
- [x] **2.9 Welcome:** animations 1–5. Builds `Pressable` (29) and `FoodPlate`, and adds the language switch.
- [x] **2.9a Glass look and tab bar:** `GlassSurface` (DESIGN.md §1b), soft color shapes behind the tabs in `ShellScaffold`, and the icon-only glass tab bar with the separate Search button (§1c, animations 30, 32 and 33). Replaces the dark label pill from 2.6 and 2.9. Search opens the field only; results come in Phase 3.
- [x] **2.9b Real photos and real numbers:** add `image` (asset path) to every recipe in the seed and its DTO, list `assets/images/recipes/` in `pubspec.yaml`, build `RecipePhoto` (DESIGN.md §1d), and show the Shah plov photo on Welcome in place of the drawn plate, without the spin. Welcome's tags show the seed's real per-serving numbers in the app's language (`33 q zülal`, `1 093 kkal`). Seed test: every recipe's image file exists and has a row in `CREDITS.md`.
- [x] **2.9c Seed fixes:** apply `docs/SEED_FIXES.md` to `assets/seed/recipes.json` (amounts, missing ingredients, servings, times, three nutrition values) and update its tests. Then the screens show the corrected numbers.
- [x] **2.10 Discover:** animations 6–10. Builds `SlidingPillSelector`, `ProgressRing` and `FlyToTarget`.
- [x] **2.9d Photo-led restyle (v3):** Anar's new direction (DESIGN.md §0). Update the color tokens (`background` #F4F5F1, `surface` #FFFFFF, new `line`), replace `ShellBackdrop`'s color circles with one shared `MeshBackground` (soft mesh gradient) on every light screen, make cards and chips light glass, restyle `GlassTabBar` as dark glass with white icons and a white active circle (§1c), and rebuild Welcome as one full-screen photo (`salmon-poke-bowl.jpg`) with the white headline, two inline photo chips and a dark-glass Start button (animations 2, 4 and 5 updated). Update the affected widget and golden-free tests. Done: the tab bar follows §1c v3.1 (glass circles on a light glass bar, white active circle), which replaced the dark glass pill described here.
- [x] **2.10a Meal categories on Discover:** includes the v3 Discover layout: greeting row, two-weight headline, horizontal category chips (white, selected = ink), and a column of large photo cards (DESIGN.md §0) instead of the green hero card and the today kcal card. Anar's change (2026-12-18): the selector shows meal categories instead of kitchens. Choices, in order: **Kasalar** (bowls), **Fit**, **Səhər** (breakfast), **Doyumlu** (hearty), **Mətbəxlər** (world kitchens, shown as a 2 × 2 collage of four dish photos so it matches the other photo chips). Picking Mətbəxlər shows a row of kitchen chips under the selector; the card shows the picked kitchen's recipe. Steps:
  1. Seed: add `categories` to each recipe and test it. Values: `bowl` (salmon-poke-bowl, black-bean-bowl), `breakfast` (menemen, kuku-herbs, qutab-greens), `hearty` (shah-plov, lula-kebab, lamb-dolma, pesto-gnocchi), `soup` (red-lentil-soup).
  2. Domain: a `MealCategory` enum (`bowl`, `fit`, `breakfast`, `hearty`, `kitchens`) and a `CategoryFilter` service with unit tests. **Fit is calculated**: at most 500 kcal and at least 15 g protein per serving, from `NutritionCalculator.perServing`, never a stored tag.
  3. `DiscoverState` keeps the picked category and, for Mətbəxlər, the picked kitchen. `TonightRecipe.pick` takes the filtered list.
  4. Widgets: `KitchenSelector` / `KitchenChip` become `CategorySelector` / `CategoryChip` (photo of the category's first recipe; a 2 × 2 photo collage for Mətbəxlər). New `KitchenChipRow` (animation 34). The heading becomes the category's title, and the right side shows the dish's kitchen.
  5. ARB, all three languages: title `Nə istəyirsən?` / `Что хочется?` / `What do you feel like?`; `Kasalar` / `Боулы` / `Bowls`; `Fit` / `Фит` / `Fit`; `Səhər` / `Завтрак` / `Breakfast`; `Doyumlu` / `Сытное` / `Hearty`; `Mətbəxlər` / `Кухни` / `Kitchens`; headings such as `Fit: 500 kkal-dan az`. Ask Anar to check the Azerbaijani.
  - Done. Where steps 3 and 4 differ from the v3 HTML, the HTML was followed: every recipe of the category is a card (no `TonightRecipe`), and there is no heading above the cards. `Nə istəyirsən?` is the row's screen reader name.
- [x] **2.11 Recipe detail:** full-width photo header (DESIGN.md §1d, not the round photo), animations 11–16. Builds `BlurSwap` and `DrawCheck`. Done before 2.9d and 2.10a, already in the v3 look; also builds `MeshBackground` for 2.9d. No steam (12): the v3 HTML removed it.
- [x] **2.12 How to make:** animations 25–28. The step timer already counts real seconds; Phase 3 adds the rest.
- [x] **2.13 Diary:** animations 17–20. Builds `RollingNumber`. Shows an example week until Phase 3 saves real meals.
- [x] **2.14 Basket:** animations 21–24, 36 and 37. Builds `AppToast`. Recipe detail fills it and the basket icons show the count; it is not saved yet.

You learn: widgets, `StatelessWidget` vs `StatefulWidget`, layout (`Column`, `Row`, `Stack`, `Expanded`, `Padding`), `ListView`, `PageView`, `CustomPainter`, `ThemeData`, `AnimationController`, implicit animations, localization.

### Phase 3: Navigation, state, favorites, pantry and cooking logic (weeks 7–9)

One task per session, in this order. Split on 2026-12-18. The servings stepper, ingredient ticks, category switching and add to basket already work since Phase 2.
- [x] **3.1 Saving on the phone:** `LocalStore` on Hive CE. The basket with its ticks, the Wolt switch, the language and "Welcome was seen" survive a restart.
- [x] **3.2 Profile:** language switch, and an **Image credits** screen that lists every photo from `assets/images/recipes/CREDITS.md` (author, license, link). Required by the CC BY-SA licenses. Early, because since 3.1 Welcome shows only once and it holds the only language switch.
- [x] **3.3 GitHub Actions:** run the format check, analyze and all tests on every push (`.github/workflows/ci.yml`).
- [x] **3.4 Diary with real meals:** save `MealLog`s with `LocalStore` in place of the example week. Log meal writes to the diary, and so does Done in cooking mode. Refresh `todayProvider` when the app comes back to the front.
- [x] **3.5 My pantry** (Anar's idea, 2026-12-18): the user picks the ingredients they have at home once, and every recipe knows about them. Opened from Profile, saved with `LocalStore`.
  - A screen to search all ingredients and tap the ones at home. Design it first; there is no HTML.
  - Every recipe starts with those ingredients already ticked as "at home", so they don't go into the basket. Ticking one on a recipe asks or offers to keep it in the pantry; decide this with the design.
  - Version 1 saves only *which* ingredients, without amounts.
  - Recipe detail also remembers that the recipe is in the basket: today, adding it again after leaving the screen clears its ticks.
- [x] **3.5a What can I cook?** (Anar's idea, 2026-12-18; needs 3.5): suggest recipes from the pantry. A plain Dart service in `domain/`, with unit tests, compares each recipe's ingredients with the pantry: first the recipes with nothing missing, then the ones with the fewest missing ("2 məhsul çatmır"). To decide: where it shows (a category chip on Discover fits the swipe deck), how many may be missing, and whether basics such as salt and water count.
  - Decided: it is the first chip on Discover (Evdəkilərdən), at most 3 ingredients may be missing, and salt counts like every other ingredient. Water did too, until 3.5b: it is never bought, so it is never missing.
- [x] **3.5b What to buy** (Anar's idea, 2026-12-19): a recipe needs 160 g of rice or one onion, but a market sells packs and kilos. The basket shows both: what to buy ("1 paket · 500 q") and, small under it, what is needed ("160 q lazımdır"). Recipe detail keeps the exact cooking amounts.
  - The basket becomes **one combined list** instead of groups by recipe. Each ingredient is there once, with the recipes that need it in small text. Design it first; `Basket.dc.html` shows the old groups.
  - A plain Dart service in `domain/`, with unit tests: add up the same ingredient over all recipes first, then round up once. Plov (400 g) and dolma (80 g) need one 800 g pack of basmati, not two.
  - Each ingredient in the seed gets how it is sold: in packs (with the sizes), by weight (pieces become grams with `grams_per_unit`), or in bunches. Use real pack sizes, checked in a Baku market, never guessed ones.
  - What is left over: when something is ticked as bought, offer to keep it in the pantry (3.5). The pantry still knows no amounts.
  - To decide: whether water and salt are on the list at all (in 3.5a they counted as normal ingredients), and what happens to a tick when another recipe needs more of the same ingredient.
  - Decided: water is never on the list (it comes from the tap), salt is. A tick counts for every recipe that needs the ingredient. When a recipe added later needs more, the tick stays if the bought pack is enough for both; otherwise only the missing part is listed, unticked.
  - Decided: as few packs as possible, then the smallest size that is enough, never two sizes mixed. Loose things are rounded up to 50 g. Herbs say "by the bunch", because a bunch has no weight on it.
  - Pack sizes and their sources are in `assets/seed/PACK_SIZES.md` (Bazarstore, Araz and Neptun, 2026-12-19). A size counts only when at least two products have it. Anar's rule (2026-12-19): nothing is written when we aren't sure (12 ingredients, listed in that file), so the basket shows only the amount needed, and every other amount is marked ≈ with a note that it is an estimate.
  - No prices until a market gives real ones. Phase 7 replaces our estimated pack sizes with the market's products and reuses the same calculation.
- [x] **3.5c Take the list with you** (Anar's idea, 2026-12-19; needs 3.5b):
  - **Share:** a button in the basket opens the phone's own share sheet with the list as plain text, so the user can save it in their notes app or send it to someone (Google Keep, Apple Notes, WhatsApp). Only what is not bought yet, with the amounts to buy, in the app's language.
  - **Own items:** the user can type their own things into the basket, such as bread or napkins, tick them and delete them. They are saved with the basket and shared with it. This is the app's own note, so there is no separate notes screen.
  - Decided (Anar): the list is shared as a tidy text. A picture in the app's look was tried and dropped: text can be ticked in a notes app, changed and copied. A picture fits sharing a recipe better.
  - Decided (Anar): an own item can have an amount without an extra step. It is typed in the same line, before or after the name ("2 çörək", "süd 1 l"), and is never required.
  - Decided: own items are typed in the first row of the list, also while the basket is empty. The newest comes first. The same name is never listed twice: typing it again moves it up, unticked. They count in every "to buy" number, but are never offered to the pantry.
- [x] **3.6 Favorites:** done early, together with 3.2, when Anar asked for a swipe deck on Discover. Swipe right or tap the heart to save, a heart on Recipe detail, and the list under Profile. Saved on the phone.
- [x] **3.7 Search and filters** on the seed data, in all three languages.
  - Decided: results show over the open tab while the tab bar keeps the text field (`/search`, `/diary/search`, …). Words are looked for in dish, ingredient and kitchen names; filters are category, kitchen, calories per serving (300, 500, 800) and diet.
- [ ] **3.8 Cooking mode extras:** the screen kept on (`wakelock_plus`), a timer that stays right while the app is in the background, and a sound or vibration when time is up.
- [ ] **3.9 Share "I cooked it" to Instagram Stories** (Anar's idea, 2026-12-18; design: DESIGN.md §7). After Done in How to make, a share sheet offers the story cards. This task builds the shared parts and the first card:
  - `StoryCard` widgets are drawn at 360 × 640 and saved as a 1080 × 1920 PNG (`RepaintBoundary` → `toImage(pixelRatio: 3)`), off screen, so the picture never depends on the phone's size. Nothing important in the top 80 px or the bottom 110 px: Instagram puts its own buttons there.
  - Sending to Instagram: Android intent `com.instagram.share.ADD_TO_STORY`, iOS `instagram-stories://share` with the pasteboard, through our own small platform channel (no pub.dev package for this is kept up to date). Instagram takes a background picture and a sticker picture. It needs a Facebook App ID since 2023 (free, from Meta for Developers; it is public, so it lives in the app config, not in `env/`). When Instagram isn't installed, the sheet still has "Other app" (`share_plus`, the phone's share sheet) and "Save picture".
  - Card "Bişirdim": the recipe's real photo full screen, name, time and the real per-serving kcal and protein, the `nush` wordmark. "Take my own photo" (`image_picker`, camera) sends the user's photo as the background and only the glass card as a sticker, which they can move in Instagram.
- [ ] **3.10 Share today's result** (Anar's idea, 2026-12-18; needs 3.9): a share button on the Diary ring card makes the "Bugünkü nəticə" card: the day's protein large, the calorie and protein rings, and the day's meals with their photos. All numbers come from the diary (`DiaryCalculator`). A "Show calories" switch hides the calories, so only protein is shared.
- [ ] **3.11 Recipe card "Bunu sınamalısan"** (Anar's idea, 2026-12-18; needs 3.9): a share button on Recipe detail. Light mesh card with the photo, kitchen, time, difficulty and the first ingredients, and an empty place under it for Instagram's link sticker. The link itself comes in Phase 6; until then the card goes without one.

You learn: go_router, Riverpod (providers, notifiers, `AsyncValue`), Dart `Timer`, local storage, and separating UI from logic.

### Phase 4: Real backend and accounts (weeks 10–12)
- [ ] Create a Supabase project and tables from the data model, with RLS policies.
- [ ] Load about 50 real recipes across 5 kitchens, with steps and ingredients, in all three languages.
- [ ] Swap `Fake…Repository` for `Supabase…Repository`.
- [ ] Add sign up and login (email, then Google), and sync favorites, pantry, basket and diary.

You learn: HTTP and JSON, `fromJson`/`toJson` with freezed, loading and error states, authentication, and keeping secrets out of code.

### Phase 5: Nutrition, goals and meal planner (weeks 13–15)
- [ ] Calculate nutrition per serving from ingredients; the servings stepper rescales it.
- [ ] **My own meals** (Anar's idea, 2026-12-18): the Diary's Add button offers "from recipes" or "my own meal". The user names the meal, searches ingredients, enters amounts and how many servings it makes, and sees calories, protein, carbs and fat update live. The numbers always come from the ingredients (`NutritionCalculator`), never typed in. Needs:
  - a much bigger ingredient list than the seed's 53, with USDA values per 100 g and names in all three languages;
  - a place to store the user's meals, and a `MealLog` that can point to one of them as well as to a recipe;
  - a screen design first, including a meal without a photo.
- [ ] Add daily goals and diary rings with real data, plus a weekly planner inside Diary.
- [ ] Add rolling numbers and ring animations on real values.

You learn: calculations in Dart, dates, forms and validation, and charts.

### Phase 6: Polish and beta (weeks 16–19)
- [ ] Empty states and dark mode.
- [ ] Have native speakers check all Azerbaijani and Russian texts.
- [ ] Merged shopping list from planned meals, minus the pantry. It feeds the combined list from 3.5b.
- [ ] Audit every animation for the reduced-motion setting and 60 fps (Design Motion Principles skill).
- [ ] Unit tests for all domain logic, widget tests for every screen, and one integration test.
- [ ] **Finish the Nush rename** (Anar, 2026-12-19; must be done before the first store upload, because after it the app id can never change): everything that still says `mise` gets the new name.
  1. App id: `com.mise.mise` becomes the final id (for example `az.nush.app`; to decide) in `android/app/build.gradle.kts` (`applicationId` and `namespace`), the Kotlin folder and `package` line of `MainActivity.kt`, and the iOS bundle id in Xcode.
  2. Dart package: `name: mise` becomes `nush` in `pubspec.yaml`, and every `package:mise/` import becomes `package:nush/`. Run `dart format .`, `flutter analyze` and the full test suite.
  3. Saved data: open the new Hive box `nush`, copy what the old `mise` box holds once, then delete the old box, with a unit test. Users of the beta keep their basket, diary and pantry.
  4. Check that nothing user-facing or in the docs still says Mise (`grep -ri mise`), apart from history in the session log.
- [ ] Beta release through Google Play internal testing and TestFlight.
- [ ] **Recipe links** (needs 3.11 and the beta's store pages): a link like `<domain>/r/shah-plov` opens the recipe in the app (Android App Links and iOS Universal Links, package `app_links`, handled by go_router), and without the app a small web page shows the recipe's photo and name with the store buttons. Instagram doesn't let an app put a link sticker on a story by itself, so sharing the 3.11 card copies the link and a toast says "Link copied, paste it into Instagram's Link sticker". To decide: the domain.

You learn: performance profiling, testing, and signing release builds.

### Phase 7: Ingredient ordering with Wolt Market (after a partner deal)
Wolt's developer platform (developer.wolt.com) has two API families: **Marketplace** integrations for merchants (orders, menus, assortment) and **Wolt Drive** for businesses that deliver their own orders with Wolt couriers. It has no public API for an app to fill a Wolt Market cart for a user, so ordering needs a partner agreement first.
- [ ] Apply as a Wolt integration partner with the beta and its user numbers; ask for a cart hand-off (deep link that opens Wolt Market with our items) or an affiliate link.
- [ ] Fallback if Wolt says no to a cart hand-off: sell the ingredients through a partner store and deliver with the Wolt Drive API (needs a merchant account, payments and a server).
- [ ] Map our ingredients to market products and prices, and pick the packs with the calculation from 3.5b. Decide what happens to the user's own items (3.5c): they are free text, so no product is known for them.
- [ ] Turn the "Order" button live: basket → cart (without pantry items) → checkout in the market's app or through their API, via a Supabase Edge Function.
- Before any deal exists, the list can be shared as text (3.5c), so users get value early.

You learn: calling third-party APIs through a server, deep links, and handling payments safely.

## Optional Claude Code skills

| Skill | Use | When |
|---|---|---|
| [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Design rules, palettes, font pairings; lists Flutter among its stacks | Phase 2 UI |
| [Design Motion Principles](https://github.com/kylezantos/design-motion-principles) | Motion timing and restraint, plus an audit mode. Its code is React/CSS, so translate it to Flutter | Phase 6 polish |
| [Taste Skill](https://github.com/Leonxlnx/taste-skill) | Polished websites | After the beta, for a landing page |

Install each one with the command in its README.
