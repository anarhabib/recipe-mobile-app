# Nush: product roadmap (Flutter)

A copy of the roadmap doc (https://claude.ai/artifact/JCWgRKaTQe6Y91vS3m2NYL), updated to match the finished design. Where they differ, `docs/DESIGN.md` wins for anything visual, and `docs/ARCHITECTURE.md` wins for code structure.

## Overview

A Flutter app for iOS and Android from the same code, released on both in parallel, where people browse recipes from many world kitchens, cook them step by step, track their nutrition, and later order the ingredients from Wolt Market. Anar is learning Flutter while building it, so every phase pairs a product goal with a Flutter skill, and every piece of code is explained line by line.

- **Who it is for:** home cooks who want ideas from different cuisines and care about what they eat.
- **Languages:** Azerbaijani (main), Russian and English, from the first version.
- **Goal 1:** browse and search recipes by **meal category** (bowls, fit meals, breakfast, hearty dishes) and, as one of the choices, by **world kitchen** (Azerbaijani, Turkish, Italian, Mexican, Hawaiian and more).
- **Goal 2:** organize food and nutrition: calories, protein, carbs and fat per recipe, logged into a daily diary and a weekly plan.
- **Goal 3 (most important, built last):** turn a recipe into a basket and order the ingredients from a market. This waits for a market partner or a public ordering API.
- **Goal 4 (Anar, 2026-12-19):** a community. People post their own recipes, follow friends and show what they cooked. This is also how Nush advertises itself: every shared recipe is a public web page and a story card that brings new people in.

## Product rules (Anar, 2026-12-19)

These hold for every phase. Check the free limits again when a phase that uses them starts, because they change.

- **iOS and Android in parallel, but not yet** (Anar, 2026-12-23; before this it was iOS first). No release work for now. Anar works on Windows, so iOS builds and TestFlight uploads run on **Codemagic**'s free personal plan (250 macOS minutes a month, checked 2026-12-19). Android comes from the same code, and Google Play needs a one-time 25 $.
- **Nothing costs money except Apple's 99 $ a year.** Every service starts on its free plan:
  - **Supabase** (accounts, database, photos, Edge Functions): 500 MB database, 1 GB files, 50 000 monthly users, 500 000 Edge Function calls (checked 2026-12-19). A free project pauses after a week without use, which stops mattering once the beta runs.
  - **Cloudflare Pages**: the website, privacy policy, recipe pages and app links at `nush-app-cag.pages.dev`. An own domain (about 10 $ a year) is optional, later.
  - **Google ML Kit** on the phone, the **OpenAI Moderation API** (free, text and images) and **Gemini Flash** on its free quota.
  - **RevenueCat** for subscriptions: free below 2 500 $ of revenue a month, then 1% (checked 2026-12-19). Apple keeps its share of each sale; join Apple's Small Business Program (free) for the lower rate.
- **A free limit stops the feature, it never charges.** No card is added where a service can bill past its free plan (Codemagic, Gemini), or billing stays switched off. Our Edge Functions keep a daily cap below each free quota, and "limit reached" is a normal state in the app: the AI feature says to try again tomorrow and everything else keeps working.
- **No ads.** Money comes only from **Nush Plus** (Phase 9). Brand recipes, recipe packs and market partnerships are later ideas, once there are users.
- **Free stays complete.** Recipes, cooking, basket, diary, sharing and the whole community are free. Plus holds what costs us money per use (AI) and the deepest extras (automatic week menu, detailed reports).
- **Food only.** People post structured recipes and food photos, never free posts. Every post is checked before others see it (Phase 8).
- **Privacy.** AI services get only the food photo and the recipe text, never a name, email or location. Photos lose their EXIF data (with GPS) on the phone before upload. On Gemini's free plan Google may use what we send to improve its models, so move to the paid plan when there are many users; that is Anar's call when the time comes.

## Core features

| Feature | What the user can do | Release |
|---|---|---|
| Recipe browsing | See recipes by meal category (Kasalar, Fit, Səhər, Doyumlu), or pick Mətbəxlər to browse by world kitchen; with photo, time and calories | MVP |
| Search and filters | Search by name or ingredient; filter by category, kitchen, calories and diet (vegetarian, halal, gluten-free) | MVP |
| Recipe detail | Ingredients with amounts, a servings stepper that rescales amounts, and the ingredients you already have marked | MVP |
| How to make (cooking mode) | One step per screen with large text, swipe or tap to the next step, a timer per step, the screen kept on while cooking | MVP |
| Nutrition per recipe | Calories, protein, carbs and fat per serving | MVP |
| Nutrition diary | Log meals and see daily rings against a goal | MVP |
| Snacks | Log a single food between meals (a handful of walnuts, two apricots) from the Diary's Add button | v1.1 |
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
| Recipe web pages | Every shared recipe has a page at `nush-app-cag.pages.dev/r/…` that opens the app, or shows the recipe and the App Store button to people without it | v1.2 |
| My recipes | Write an own recipe in a structured form: photo, ingredients picked from our list with amounts, steps; calories are calculated. Keep it private or share it from the profile | v1.3 |
| Follow and profiles | A public profile (@name) with recipes and badges; follow people and see what they post and cook. No messages at first | v1.3 |
| I cooked it too | Add an own photo under someone's recipe; the recipe shows how many people cooked it | v1.3 |
| Remix | Copy a recipe into the form and change it; the original author stays credited | v1.3 |
| Family recipes | A private collection that only invited family members see | v1.3 |
| Weekly challenge | "Bu həftə: qutab": the most cooked entries show on Discover | v1.3 |
| Invite links | Invite a friend with a personal link; the inviter gets a bonus | v1.3 |
| Nush Plus | Subscription with a 7-day free trial, monthly or yearly, and a lifetime "Founder" option | v1.4 |
| Calories from a plate photo | Plus. Exact for our recipes (only the portion is estimated); for other food the AI suggests and the user confirms | v1.5 |
| AI kitchen help | Plus. "What can I cook from what's at home" with AI, ingredients from a fridge photo | v1.5 |
| Ingredient ordering | Send the basket (without pantry items) to a market and pay | v2.0, after a partner deal |

The basket is the bridge to ordering. Once it exists, ordering is just "send this basket to a market", so nothing has to be rebuilt.

## Screens (final, from the design)

The bottom nav is a frosted glass pill with 4 icon-only tabs (**Discover**, **Diary**, **Basket** and **Profile**), plus a separate round **Search** button that turns into a search field. Every screen uses the frosted glass look (DESIGN.md §1b–1c). The planner becomes part of Diary in v1.1.

1. **Welcome / onboarding** (`design/screens/Main.dc.html`): splash, then the welcome screen in the phone's language (ARCHITECTURE.md §12); later, diet and calorie goal questions.
2. **Discover** (`Home.dc.html`, changed in DESIGN.md §5): greeting, meal category selector (the last choice, Mətbəxlər, opens a row of world kitchens), the category's recipes as a deck to swipe (right saves, left skips), and *See all*.
3. **Recipe detail** (`Recipe.dc.html`): plate, servings stepper, macros, ingredients checklist, *How to make*, *Add to basket*.
4. **How to make** (`Cook.dc.html`): step-by-step cooking mode with timers.
5. **Nutrition diary** (`Nutrition.dc.html`): week strip, rings, meals.
6. **Basket** (`Basket.dc.html`): grouped shopping list and the Wolt Market order card ("Tezliklə" until Phase 7).
7. **Profile** (no HTML; DESIGN.md §5): language, favorites and photo credits now; My pantry, goals and settings later. In Phase 8 it gets the public profile header and "My recipes" (DESIGN.md §8).
8. **Community** (Phase 8, DESIGN.md §8): new recipe form, author profile, the Dostlardan chip on Discover, the "cooked it" strip on Recipe detail, the report sheet, the weekly challenge.
9. **Nush Plus** (Phase 9, DESIGN.md §9): paywall sheet and the Plus row in Profile. **Plate photo** (Phase 10, DESIGN.md §10) in Diary.

## Data model (Supabase tables)

| Table | Main fields |
|---|---|
| kitchens | id, name, short_name, image |
| recipes | id, kitchen_id, categories (`bowl`, `breakfast`, `fast-food`, `hearty`, `soup`, `sweets`; *fit* is calculated, not stored), title, image, time_minutes, difficulty (`easy`, `medium`, `hard`), servings, diets (`halal`, `vegetarian`, `gluten_free`), plate_colors |
| recipe_steps | recipe_id, step_number, tag, title, text, image, video_url (later), timer_seconds (optional), ingredient_ids |
| ingredients | id, name, unit (`g`, `piece`, `sheet`, `tbsp`, `clove`), grams_per_unit, calories_per_100g, protein, carbs, fat, fiber (all per 100 g), color, icon (a code such as `rice`), sold (how a market sells it, see `assets/seed/README.md`), is_approximate (the values are from a similar food, so the app shows ≈) |
| recipe_ingredients | recipe_id, ingredient_id, amount |
| profiles | id (the auth user), handle (unique `@name`), display_name, avatar, bio, daily_calorie_goal, diet, **plan** (`free` or `plus`, from the first account), plan_until, trust_level (`new`, `trusted`), referral_code, referred_by, created_at. Only the server writes plan and trust_level |
| favorites | user_id, recipe_id, seq (the order of adding, also in the next four) |
| pantry_items | user_id, ingredient_id, added_at (an amount can come later) |
| custom_meals | id, user_id, name (one language, as typed), servings |
| custom_meal_ingredients | custom_meal_id, ingredient_id, amount |
| meal_logs | user_id, id (text, made by the app from the meal), date, meal (breakfast, lunch, dinner, snack), recipe_id (custom_meal_id comes with custom meals), servings |
| meal_plans | user_id, id (made as in meal_logs), date, meal, recipe_id, servings |
| basket_recipes | user_id, recipe_id, servings, ingredient_ids, bought_ids. Amounts come from the recipe |
| basket_own_items | user_id, name (as typed), amount, unit, is_bought |
| feature_flags | key, enabled, plan_required (`free` or `plus`), min_app_version |
| usage_counters | user_id, feature, day, count: keeps AI use under the daily caps |

**Community tables (Phase 8).** A user's recipe goes into the same `recipes`, `recipe_ingredients` and `recipe_steps` tables as ours, so Discover, cooking mode, nutrition and the basket work for it unchanged. `recipes` gets: author_id (null for Nush's own recipes), visibility (`private`, `family`, `followers`, `public`), status (`draft`, `checking`, `published`, `hidden`, `rejected`), remix_of, family_id, challenge_id, source_language.

| Table | Main fields |
|---|---|
| follows | follower_id, followee_id, created_at |
| blocks | blocker_id, blocked_id |
| cooked_posts | id, user_id, recipe_id, photo, note (optional, short), status, created_at |
| reports | id, reporter_id, target_type (`recipe`, `cooked_post`, `profile`), target_id, reason (`not_food`, `offensive`, `spam`, `stolen_photo`), note, created_at |
| families, family_members | id, name, owner_id; family_id, user_id |
| challenges | id, title (three languages), starts_on, ends_on |
| invites | code, owner_id, kind (`friend`, `creator`), uses |
| moderation_log | target_type, target_id, step (`mlkit`, `openai`, `gemini`), result, created_at |

A recipe's nutrition is calculated from its ingredients, so one table of ingredient nutrition feeds every recipe. The same ingredient list later maps to market products.

Every text a user reads in these tables (names, titles, step tags and texts) is stored in all three languages. Units, difficulty and diets are stored as fixed codes, and their labels live in the ARB files. See `docs/ARCHITECTURE.md` §12.

## Roadmap, step by step

There are 11 phases (0 to 10). Phases 0 to 6 take about 19 weeks at roughly 10 hours a week. Phase 7 waits for a market partner, so after the beta the work goes on with Phases 8, 9 and 10, which are planned in less detail and get their task numbers when they start. Each phase ends with something that runs on your phone and a list of Flutter skills you now know. Week counts are estimates.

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
- [x] **3.5d At home, kept up to date** (Anar, 2026-12-23): in the Basket, without amounts: running low, places, use soon, what ran out after cooking.
- [x] **3.5a What can I cook?** (Anar's idea, 2026-12-18; needs 3.5): suggest recipes from the pantry. A plain Dart service in `domain/`, with unit tests, compares each recipe's ingredients with the pantry: first the recipes with nothing missing, then the ones with the fewest missing ("2 məhsul çatmır"). To decide: where it shows (a category chip on Discover fits the swipe deck), how many may be missing, and whether basics such as salt and water count.
  - Decided: it is the first chip on Discover (Evdəkilərdən), only recipes with nothing missing (Anar, 2026-12-22; 1 or 2 missing are listed apart on See all), and salt, sugar, black pepper and cooking oil (sunflower, olive, corn, rapeseed; not butter) hide no recipe: the card says when one is missing (`PantryMatch.basicIds`). Water is never bought, so it is never missing.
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
  - Changed (Anar, 2026-12-22): sharing moved to the bottom of the basket, in the place of the Wolt order bar: "WhatsApp-da paylaş", and a round button for every other app.
- [x] **3.6 Favorites:** done early, together with 3.2, when Anar asked for a swipe deck on Discover. Swipe right or tap the heart to save, a heart on Recipe detail, and the list under Profile. Saved on the phone.
- [x] **3.7 Search and filters** on the seed data, in all three languages.
  - Decided: results show over the open tab while the tab bar keeps the text field (`/search`, `/diary/search`, …). Words are looked for in dish, ingredient and kitchen names; filters are category, kitchen, calories per serving (300, 500, 800) and diet.
- [x] **3.8 Cooking mode extras:** the screen kept on (`wakelock_plus`), a timer that stays right while the app is in the background, and a sound or vibration when time is up.
  - Decided (Anar, 2026-12-20): the timer also shows on the lock screen and rings while the phone is locked. On Android a notification counts down by itself and turns into the alarm. On an iPhone the alarm is planned too, but the countdown card needs a Live Activity (Phase 6).
- 3.9 to 3.11, the Instagram story cards, moved to Phase 6 (Anar, 2026-12-20).

You learn: go_router, Riverpod (providers, notifiers, `AsyncValue`), Dart `Timer`, local storage, and separating UI from logic.

### Phase 4: Real backend and accounts (weeks 10–12)
Numbered on 2026-12-20. Accounts come after the recipes, because the app stays fully usable without one.
- [x] **4.1 Recipe tables:** a Supabase project for Nush (free plan, its own project), the tables `kitchens`, `ingredients`, `recipes`, `recipe_ingredients` and `recipe_steps` with RLS (everyone reads, nobody writes from the app), and the seed loaded into them. The SQL lives in `supabase/`.
- [x] **New animations (motion v4)** (Anar, 2026-12-20, outside the plan): the opening, light springs and Welcome as three pages. Rules: DESIGN.md §4.
- [x] **4.2 Recipes from Supabase:** swap `FakeRecipeRepository` for `SupabaseRecipeRepository`. Keys come from `env/dev.json`. The photos move to Supabase Storage, and the last loaded recipes and photos are kept on the phone. Last step, only after the app works from Supabase (Anar, 2026-12-20): delete `FakeRecipeRepository`, `RecipeLocalSource` and the photos from the app, and take the seed out of `pubspec.yaml`. So the very first start needs internet. `recipes.json` stays in the repo as the source of `seed.sql`, and the photo credits must still show in Profile. **Keep the app small (Anar):** saved photos get a size limit with the oldest deleted first, and cards load a smaller photo than Recipe detail. Measured before the task: the 50 photos are 7.7 MB of the app.
- [x] **4.3 Feature flags:** `FeatureFlags` reads `feature_flags` once at start and keeps them with `LocalStore`. Every new or Plus feature asks it, so a feature can be switched on, off or into Plus without a new app version. Defaults live in the code and are off, so a first start without internet is safe.
- [x] **4.4 Accounts with email:** sign up, log in, log out, and deleting the account inside the app (Apple requires it). `profiles` with a unique `@name` picked at sign-up, a `plan` (`free` from the start) and a `trust_level`. RLS lets nobody change their own plan; only the server writes it (Phase 9). Done now so the database never needs reshaping for Plus.
- [x] **4.5 Sync:** favorites, pantry, basket and diary go to the account. What is already on the phone is kept at the first login.
- [x] **4.6 Google sign-in:** built together with 4.4 and tried from start to finish with a real Google account (2026-12-20). Discover greets a signed-in user by name. Apple's button is built but off; the rest of it moved to Phase 6.
- [x] **4.7 About 50 real recipes** across 5 kitchens, with steps, ingredients and free-license photos, in all three languages.
- [ ] **4.8 More recipes** (Anar, 2026-12-22: as many as possible, fast food too, from reliable sources and measured with our healthy rule), in batches:
  - Fast food made at home: 31 recipes, the category **Fast food** and the American kitchen.
  - Azerbaijani national dishes from azerbaijan.az: 25 recipes, and the category **Sweets** (Şirniyyat; Anar: "sirniyatlar da ayri basliq olmalidir").
  - Feedback button on every recipe, read only by Anar (2026-12-23).
  - Goal (Anar, 2026-12-23): as many recipes as possible (at least 500), Azerbaijani and world cuisine. Batches of 10-20; each one reaches `main`. 218 so far.
  - Left: both batches are loaded into `nush-dev` once the new app is on the phone.
  - Next: national dishes that only wait for a good free photo (the vegetable and fruit dolmas, shashandaz, umaj, arishta, sulu khangal, Ordubad roll, Baku gurabiya and others). Anar's own photos would do.

You learn: HTTP and JSON, `fromJson`/`toJson` with freezed, loading and error states, authentication, and keeping secrets out of code.

### Phase 5: Nutrition, goals and meal planner (weeks 13–15)
- [x] **5.1 Nutrition per serving** from the ingredients, with rolling numbers and rings on real values: already built in 2.11, 2.13 and 3.4 (`NutritionCalculator`, `ServingScaler`). The numbers are per serving, so the servings stepper changes the ingredients, not them.
- [x] **5.2 Daily goals from the body** (Anar, 2026-12-20): after Welcome, and later from Profile, the user enters sex, age, height, weight and activity, and picks losing, keeping or gaining weight. Calories and the other goals are worked out with a published formula (`docs/NUTRITION_GOALS.md`), can be changed by hand, and fill the rings of the Diary and the bars of Recipe detail.
- [x] **5.2b Healthy dishes, goal notifications and badges** (Anar, 2026-12-20): a switch that offers only healthy dishes (`docs/HEALTHY_FOOD.md`), notifications when the day is under or over the goal, colored days in the Diary, and a small badge for a week of reached goals.
- [x] **5.3 Bigger ingredient list:** far more than the recipes' own, with USDA values per 100 g and names in all three languages. Needed for 5.4 and for users' recipes (Phase 8). Done (2026-12-20): 322 more, so 418 are in `nush-dev`. 17 local foods that USDA lacks have the values of a similar food (`is_approximate`).
  - Decided (Anar, 2026-12-20): start with the 300–400 most used ingredients; the list lives on the server, so the app doesn't grow; Anar checks the Azerbaijani names. Ask Anar before writing anything to `nush-dev`. Each one also needs `saturates`, `sugars`, `salt` and `food_group` (`docs/HEALTHY_FOOD.md`).
- [x] **5.4 My own meals** (Anar's idea, 2026-12-18): the Diary's Add button offers "from recipes" or "my own meal". The user names the meal, searches ingredients, enters amounts and how many servings it makes, and sees calories, protein, carbs and fat update live. The numbers always come from the ingredients (`NutritionCalculator`), never typed in. Needs:
  - the bigger ingredient list (5.3, done): search all 418, and show ≈ before every number made from an approximate one;
  - a place to store the user's meals, and a `MealLog` that can point to one of them as well as to a recipe (`meal_logs.recipe_id` can't be empty now, and `MealLogDto` and `MealsTable` are built on it);
  - a screen design first, including a meal without a photo.
  - Done (2026-12-20, from the cloud): design `design/screens/OwnMeal.dc.html`, the Add sheet, the own meal page, ingredient search over all 418, the amount sheet, ≈ everywhere, own meals in the Diary, goals and sync. The migration `own_meals` must be in `nush-dev` before this build runs with an account.
- [x] **5.5 Weekly planner** inside Diary. The plan syncs with the account since 2026-12-23.
- [x] **5.6 Recipes for my goals** (from Anar's wish, 2026-12-20): Discover suggests recipes that fit what is left of the day's goals.
- [x] **5.7 Playful notes** (Anar's idea, 2026-12-22): a user with own goals who eats something that isn't healthy gets a small joke as a notification and on the Diary. Rules in `docs/NUTRITION_GOALS.md`.

You learn: calculations in Dart, dates, forms and validation, and charts.

### Phase 6: Polish and beta (weeks 16–19)
- [x] Dark mode (follows the phone; `design/screens/DarkMode.dc.html`).
- [x] **Tablets and foldables** (Anar, 2026-12-22): two columns on an open foldable, two panes and the tab bar at the left on a tablet and an open iPhone Duo, How to make on a half-folded phone, and phones that stay upright. Rules: DESIGN.md §3b.
  - Still open: try it on a real tablet and foldable, and build with the iOS 27.1 SDK (Xcode 27.1). An older SDK leaves part of the Duo's inner screen empty.
- [x] Empty states: one look for all of them (`EmptyNote`, DESIGN.md §3).
- [ ] Have native speakers check all Azerbaijani and Russian texts.
- [x] Merged shopping list from planned meals, minus the pantry. It feeds the combined list from 3.5b. Done (2026-12-20, from the cloud): a card above the Basket's list, "Səbətə at" adds the plan's recipes.
- [ ] Audit every animation for the reduced-motion setting and 60 fps (Design Motion Principles skill).
- [ ] **App size** (Anar, 2026-12-20: measure here, not in every task): build with `flutter build apk --analyze-size --target-platform android-arm64`, then remove or shrink what is biggest.
- [ ] **Thousands of recipes** (Anar, 2026-12-20), only when the catalog passes about 2 000: (1) download only the changed recipes instead of the whole list (`updated_at` per recipe and a table of deleted ids), (2) read the saved list off the main thread, (3) beyond about 10 000, search and browse on the server, page by page. Measured with 50 recipes, compressed: the list is 7.5 KB plus ingredients 7 KB, the steps 43 KB. So 1 000 recipes are about 150 KB, once per change, and 2 KB per opened recipe.
- [ ] Unit tests for all domain logic, widget tests for every screen, and one integration test.
  - Part done (2026-12-22, from the cloud): tests for the sync core (`TableSync`, `SyncedCopy`, every synced table's rows), `todayLeftProvider`, Favorites, the plan sheet, `AmountStepper` and `RiseIn`. Still open: the integration test (it needs an emulator) and a few small shared widgets.
- [ ] **Finish the Nush rename** (Anar, 2026-12-19; must be done before the first store upload, because after it the app id can never change): everything that still says `mise` gets the new name.
  1. App id: `com.mise.mise` becomes the final id (for example `az.nush.app`; to decide) in `android/app/build.gradle.kts` (`applicationId` and `namespace`), the Kotlin folder and `package` line of `MainActivity.kt`, and the iOS bundle id in Xcode.
  2. Done on 2026-12-23. Dart package: `name: mise` becomes `nush` in `pubspec.yaml`, and every `package:mise/` import becomes `package:nush/`. Run `dart format .`, `flutter analyze` and the full test suite.
  3. Check that nothing user-facing or in the docs still says Mise (`grep -ri mise`), apart from history in the session log.
- [ ] **Website on Cloudflare Pages** (`nush-app-cag.pages.dev`, free): a one-page landing, the privacy policy and the terms. TestFlight and the App Store need the privacy link, and the terms say what may be posted before Phase 8 opens the community.
  - Built (2026-12-23) in `web/`, with recipe pages and invitation pages. Online since 2026-12-25 at `nush-app-cag.pages.dev` (`nush.pages.dev` and `nush-app.pages.dev` were not free); an own domain comes later. **Left:** switch `web_links` on.
- [ ] **Free test on Anar's own iPhone** (Anar, 2026-12-19: set it up later, once many more features are done, and before buying the Apple Developer account): GitHub Actions builds an unsigned `.ipa` (`.github/workflows/ios.yml`, since 2026-12-22), and **Sideloadly** on Windows signs and installs it with a free Apple ID over a USB cable. Limits of a free Apple ID: the app stops opening after 7 days and has to be installed again, and push notifications and Sign in with Apple don't work, so test those only after the paid account. The next file goes on the phone only after the AI and Plus features (Anar, 2026-12-23).
- [ ] **Cooking timer on the iPhone's lock screen** (Anar, 2026-12-20; needs the first iOS build): a Live Activity, a small SwiftUI widget extension that counts down by itself with `Text(timerInterval:)`, also in the Dynamic Island. It starts and stops behind `TimerNotifier`, like the Android card. The first iOS build also has to check `nush/timer_alarm` in `AppDelegate.swift` and the planned alarm from 3.8, which were written without a Mac.
- [ ] **Sign in with Apple** (moved from 4.6; needs the paid Apple account): its keys, a test on an iPhone, switching on `apple_sign_in`, and taking the app's permission back from Apple when an account is deleted (Apple requires it). Apple requires its own sign-in when an app offers Google, so this comes before the App Store.
- [ ] **Publish the Google project**, which is in *Testing*: until then only listed test users can sign in (`supabase/README.md`). Anar wants sign-in open to everyone, but left it for last, just before production (2026-12-23).
- [ ] Beta release through **TestFlight**, built and uploaded by Codemagic (free personal plan, billing off). Google Play internal testing runs in parallel (Anar, 2026-12-23).
- **Instagram story cards**, moved here from Phase 3 (Anar, 2026-12-20): the iPhone side can only be tried with an iOS build, and a card is worth little before recipe links exist. They keep their numbers.
- [ ] **3.9 Share "I cooked it" to Instagram Stories** (Anar's idea, 2026-12-18; design: DESIGN.md §7). After Done in How to make, a share sheet offers the story cards. This task builds the shared parts and the first card:
  - `StoryCard` widgets are drawn at 360 × 640 and saved as a 1080 × 1920 PNG (`RepaintBoundary` → `toImage(pixelRatio: 3)`), off screen, so the picture never depends on the phone's size. Nothing important in the top 80 px or the bottom 110 px: Instagram puts its own buttons there.
  - Sending to Instagram: Android intent `com.instagram.share.ADD_TO_STORY`, iOS `instagram-stories://share` with the pasteboard, through our own small platform channel (no pub.dev package for this is kept up to date). Instagram takes a background picture and a sticker picture. It needs a Facebook App ID since 2023 (free, from Meta for Developers; it is public, so it lives in the app config, not in `env/`). When Instagram isn't installed, the sheet still has "Other app" (`share_plus`, the phone's share sheet) and "Save picture".
  - **Done (2026-12-22):** the card "Bişirdim", the share page after Done, "Other app", "Save picture", "Take my own photo" with the sticker card, and the code that opens Instagram. The Facebook App ID is in `lib/core/env/meta_app.dart`. **Left:** a try on a real Android phone and iPhone.
  - Card "Bişirdim": the recipe's real photo full screen, name, time and the real per-serving kcal and protein, the `nush` wordmark. "Take my own photo" (`image_picker`, camera) sends the user's photo as the background and only the glass card as a sticker, which they can move in Instagram.
- [x] **3.10 Share today's result** (Anar's idea, 2026-12-18; needs 3.9): a share button on the Diary ring card makes the "Bugünkü nəticə" card: the day's protein large, the calorie and protein rings, and the day's meals with their photos. All numbers come from the diary (`DiaryCalculator`). A "Show calories" switch hides the calories, so only protein is shared.
- [x] **3.11 Recipe card "Bunu sınamalısan"** (Anar's idea, 2026-12-18; needs 3.9): a share button on Recipe detail. Light mesh card with the photo, kitchen, time, difficulty and the first ingredients, and an empty place under it for Instagram's link sticker. The link itself comes with Recipe links below; until then the card goes without one.
- [ ] **Recipe links** (needs 3.11 and the beta's store pages): a link like `<domain>/r/shah-plov` opens the recipe in the app (Android App Links and iOS Universal Links, package `app_links`, handled by go_router), and without the app a small web page shows the recipe's photo and name with the store buttons. Instagram doesn't let an app put a link sticker on a story by itself, so sharing the 3.11 card copies the link and a toast says "Link copied, paste it into Instagram's Link sticker". Decided (2026-12-19): the domain is `nush-app-cag.pages.dev` on Cloudflare Pages, which also serves the `apple-app-site-association` and `assetlinks.json` files the app links need. The page has the photo as its link preview, so a recipe sent on WhatsApp shows it. An own domain later is optional.
  - Built (2026-12-23): the pages, sharing the link (and copying it for Instagram), and `nush://` links that open the app. **Left:** Universal Links and Android App Links, which need the Apple team id and the Android signing key.

You learn: performance profiling, testing, and signing release builds.

- [ ] **Turkish and German** (Anar, 2026-12-24: later, not now). The app gets `tr` and `de` next to AZ, RU and EN, and a phone set to them opens in them. Needs: `app_tr.arb` and `app_de.arb`; `tr` and `de` in `LocalizedText`, the seed (recipes, steps, ingredients) and the `jsonb` columns; dates, numbers and plurals; Turkish capital letters (`i` / `İ`) in `lib/core/l10n/`; the AI questions, notifications, the website's privacy and terms; the Profile switch, which has room for three. A speaker checks the texts.

### Phase 7: Ingredient ordering with Wolt Market (after a partner deal)

**Set aside (Anar, 2026-12-22):** the app doesn't order for now, and nothing in it mentions Wolt. The Basket shares the list on WhatsApp or in any other app instead. The old order card is in git at `bf09776`.

This phase waits for a partner and needs users first, so Phases 8 to 10 may come before it.
Wolt's developer platform (developer.wolt.com) has two API families: **Marketplace** integrations for merchants (orders, menus, assortment) and **Wolt Drive** for businesses that deliver their own orders with Wolt couriers. It has no public API for an app to fill a Wolt Market cart for a user, so ordering needs a partner agreement first.
- [ ] Apply as a Wolt integration partner with the beta and its user numbers; ask for a cart hand-off (deep link that opens Wolt Market with our items) or an affiliate link.
- [ ] Fallback if Wolt says no to a cart hand-off: sell the ingredients through a partner store and deliver with the Wolt Drive API (needs a merchant account, payments and a server).
- [ ] Map our ingredients to market products and prices, and pick the packs with the calculation from 3.5b. Decide what happens to the user's own items (3.5c): they are free text, so no product is known for them.
- [ ] Turn the "Order" button live: basket → cart (without pantry items) → checkout in the market's app or through their API, via a Supabase Edge Function.
- Before any deal exists, the list can be shared as text (3.5c), so users get value early.

You learn: calling third-party APIs through a server, deep links, and handling payments safely.

### Phase 8: Community: own recipes, friends and sharing (v1.3, after the beta)
Design first: every screen here is in DESIGN.md §8 and gets its HTML reference before it is built. Code structure and moderation rules are in ARCHITECTURE.md §13.
- [x] **My recipes** (private first; design `design/screens/OwnRecipe.dc.html`, approved by Anar 2026-12-22; the request for a missing ingredient is its own task below): the structured form. Photo, name, kitchen, category, time, servings, ingredients **picked from our ingredient list** with amounts, and steps with optional timers. Calories and macros update live from `NutritionCalculator` and can never be typed. An ingredient we don't have can't be typed in: "Siyahıda yoxdur?" sends us a request, so every number stays real. Needs the bigger ingredient list from Phase 5.
- [x] **Food-only check** (2026-12-23, without any paid service or key): the phone looks for food in the photo of a shared recipe (Google ML Kit on Android, Apple's Vision on iPhone), and the server hides shared texts with a blocked word. A profile photo isn't checked by itself, only through reports.
- [ ] **Check photos on the server** (Anar, 2026-12-23: not now, if the app does well): OpenAI's free moderation finds nudity and violence, also in profile photos. It needs an OpenAI key. This, or something like it, must work **before sharing with everyone opens**. Gemini's free plan can't be used: its terms forbid apps that people under 18 are likely to use, and sending personal information.
- [x] **"Siyahıda yoxdur?"**: a link in the ingredient search that sends us the name of a missing ingredient, into the table `ingredient_requests`. Done (2026-12-23).
- [x] **Profile and follow** (2026-12-23): a public profile (`@name`, photo, short bio, recipes) and a follow button, finding people by name, a **Dostlardan** chip on Discover with the recipes of the people you follow, and blocking. Recipes can be for me or for my followers. How often recipes were cooked comes with "I cooked it too", badges with the challenge.
- [ ] **Who sees it**, the rest ("for me", "family" and "followers" are done): each recipe is for me, family, followers or everyone ("everyone" is the missing one). A new account shares with followers only. It becomes `trusted`, and can share with everyone, after 7 days and 3 published recipes without an upheld report.
- [x] **Report and auto-hide** (2026-12-23): a report sheet (not food, offensive, spam, stolen photo). Three reports from different people hide the post until Anar looks at it in the Supabase dashboard. What someone reported is hidden for them at once. With block, the food check and a contact email this covers Apple's rules for user content (guideline 1.2).
- [x] **I cooked it too** (2026-12-23): after Done in How to make, the share sheet (3.9) also offers "Nush-da paylaş". The photo goes through the same check and shows in a strip on the recipe, with "14 nəfər bişirib". Photos are for followers only until the server checks them.
- [x] **Remix** (2026-12-23): ⋯ on Recipe detail → "Remiks et" opens the form filled with a friend's recipe or one of ours, without the photo, as "Yalnız mən". `remix_of` keeps "Remiks: @leyla" (or "Nush reseptinin remiksi") on it.
- [x] **Family recipes** (2026-12-23): a family group joined by an invite code (the invite link works once `web_links` is on); "Nənəmin dolması" is seen only by its members. Free, not part of Plus.
- [ ] **Recipe pages, story cards and invites:** every public user recipe gets its `nush-app-cag.pages.dev/r/…` page (Phase 6), and the story cards from 3.9 to 3.11 show the author's `@name` next to the logo. Each user has an invite link (`nush-app-cag.pages.dev/i/<code>`); a friend who joins gives the inviter a bonus (a badge now, a Plus week once Phase 9 exists).
- [x] **Dish of the week and badges** (2026-12-23): "Bu həftə: …" as a slim card on Discover opens one of our recipes, a new one every Monday, with how many cooked it. A profile shows its badges: first dish, 10 dishes, first recipe, cooked 10 times by others. Not built: a challenge with users' own entries, which needs them to say which dish their recipe is.
- Not planned yet: direct messages. They are the hardest part to keep safe, so they wait until the community needs them.

You learn: user-generated content, Row Level Security by visibility, Supabase Storage, Edge Functions, on-device ML.

### Phase 9: Nush Plus (v1.4)
Screens in DESIGN.md §9. Nothing free becomes paid.
- [ ] **RevenueCat and App Store Connect:** a monthly and a yearly subscription (with a discount), both with a **7-day free trial**, and a one-time lifetime **"Founder"** purchase for the first users. About 3–5 $ a month, set with Apple's price tiers for Azerbaijan. Package `purchases_flutter`.
- [ ] **The plan comes from the server:** a RevenueCat webhook calls an Edge Function that writes `profiles.plan`. The app uses RevenueCat's customer info only to unlock at once after a purchase. Plus features ask `FeatureFlags` together with the plan.
- [ ] **Paywall sheet and the Plus row in Profile**, with Restore purchases, the price after the trial and the terms and privacy links (Apple requires all three). The paywall opens only when someone taps a Plus thing, never by itself.
- [x] **Automatic week menu** for the user's goal, turned into the basket in one tap (Anar, 2026-12-22): `design/screens/WeekMenu.dc.html`. Only for Plus; hidden from others until the paywall exists.
- [ ] **Plus extras without AI first:** the automatic week menu is done (the simple weekly planner from Phase 5 stays free); detailed nutrition reports; unlimited collections.
- [ ] **Creator codes:** bloggers and cooks get their own App Store offer code; the subscriptions each code brings are counted, and their share is paid by hand at first.

You learn: in-app purchases, webhooks, entitlement checks on the server.

### Phase 10: AI in Plus (v1.5)
Screens in DESIGN.md §10. **Built 2026-12-22, to be tried with the real AI on a phone before ticking.** Every AI call goes through an Edge Function with a daily cap per user and a global cap under Gemini's free quota.
**Gemini tier (Anar, 2026-12-23):** stays free until there are 10 Plus subscribers, then moves to the paid tier. Before that, AI is not opened to users in the EEA, Switzerland or the UK: [Google's terms](https://ai.google.dev/gemini-api/terms) allow only the paid tier there, and on the free tier Google may use what is sent to improve its products.

**Limits on the paid tier (Anar, 2026-12-23; build it when Gemini moves to paid):** 20 requests a day per user stays, with no monthly limit. A user's first 150 requests of a month use the stronger model and the rest the cheaper `gemini-3.5-flash-lite`, so nobody is blocked. Estimate (about 2,000 tokens in and 1,000 out per request, not measured): the heaviest user's monthly cost drops from about $6 to $3.
- [ ] **Calories from a plate photo.** If the dish is one of ours (or was just cooked), the user confirms it and the photo only estimates the portion, so the numbers are the recipe's own per serving × the portion. Otherwise Gemini suggests the dishes or ingredients with grams, the user corrects them ("plov, 1 boşqab, yağlı") and confirms. The AI only gives names and grams; calories always come from our ingredient table (USDA per 100 g), so the "real numbers" rule holds. Photo meals are marked ≈ in the Diary, because portions from a photo are often 20–40% off.
- [ ] **What can I cook, with AI:** suggestions from the pantry and what's missing, our recipes first.
- [ ] **Ingredients from a fridge photo** fill the pantry after the user confirms them.
- Ideas for later: translating user recipes into the other two languages, brand recipes marked as sponsored, recipe packs from cooks with a revenue share, market partnerships (Phase 7).
- Later idea (Anar, 2026-12-28, not important now): a lock screen panel like Welmi's Live Activity with calories left, eaten, burned, macros and quick buttons to add a meal.

You learn: calling AI models safely through a server, quotas, and showing uncertain results honestly.

## Optional Claude Code skills

| Skill | Use | When |
|---|---|---|
| [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Design rules, palettes, font pairings; lists Flutter among its stacks | Phase 2 UI |
| [Design Motion Principles](https://github.com/kylezantos/design-motion-principles) | Motion timing and restraint, plus an audit mode. Its code is React/CSS, so translate it to Flutter | Phase 6 polish |
| [Taste Skill](https://github.com/Leonxlnx/taste-skill) | Polished websites | After the beta, for a landing page |

Install each one with the command in its README.
