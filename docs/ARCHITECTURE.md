# Nush: app architecture

This is the structure for the Flutter app. It is built to grow from a learning project into a production app without being rewritten. Claude Code must follow it. If something here needs to change, Claude Code should propose the change and explain why before doing it.

## 1. Principles

1. **Feature-first.** Code is grouped by what the user does (recipes, cooking, nutrition, basket), not by file type. Each feature can be understood, tested and deleted on its own.
2. **Three layers per feature.** `presentation` shows things, `domain` decides things, and `data` fetches and stores things. Dependencies point inward only: presentation → domain ← data. The domain layer never imports Flutter UI, Supabase or Hive.
3. **One source of truth for design.** Colors, text styles, spacing, radii, durations and curves live in `lib/core/theme/` and `lib/core/motion/`. A widget never writes `Color(0xFF...)` or `Duration(milliseconds: ...)` inline.
4. **Immutable data.** Models are immutable (`freezed`). State changes go through Riverpod notifiers, never through global variables.
5. **Fake first, real later.** Every repository has an interface. Phase 2 uses `Fake...Repository` with local seed data, and Phase 4 swaps in `Supabase...Repository` with a one-line provider change. Screens never notice.
6. **Small files.** Aim for one widget or class per file and under about 200 lines. Split a widget as soon as it has a clearly named part.
7. **Everything is testable.** Business logic, such as nutrition math, scaling servings, merging shopping lists and subtracting the pantry, is plain Dart in `domain/` and gets unit tests.

## 2. Packages

Add packages with `flutter pub add <name>` so pub.dev gives the current version. Do not pin versions from memory.

| Purpose | Package | Notes |
|---|---|---|
| State management | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` (dev) | `Notifier` / `AsyncNotifier` with code generation |
| Routing | `go_router` | `StatefulShellRoute` for the bottom nav |
| Models | `freezed_annotation`, `json_annotation`, `freezed` (dev), `json_serializable` (dev), `build_runner` (dev) | Immutable models plus JSON |
| Fonts | no package | Onest and Inter, bundled in `assets/fonts/`. Not `google_fonts`: its Onest files have no ə |
| iPhone page change | `cupertino_ui` | Only `stacked_page.dart`. `material_ui` brings it anyway, so it adds nothing |
| Local storage | `hive_ce`, `hive_ce_flutter` | Favorites, pantry, basket, offline cache. Hive CE is the maintained community fork of Hive |
| Backend (Phase 4) | `supabase_flutter` | Database, auth, storage |
| Images | `cached_network_image`, `flutter_cache_manager`, `http` | Recipe photos from our server, saved on the phone with a limit (`core/photos/`). `image` (dev only) makes the two sizes |
| Web links | `url_launcher` | Opens photo originals and licenses in the browser |
| Camera | `image_picker` | The user's own photo on a story card (3.9) |
| Sharing | `share_plus` | Opens the phone's share sheet with the shopping list |
| Cooking mode | `wakelock_plus` | Keeps the screen on while cooking |
| Timer alarm | `flutter_local_notifications`, `timezone` | The cooking timer on the lock screen and its alarm. Plain local notifications, no server and no cost |
| Charts (if needed) | `fl_chart` | Weekly bars. The rings are custom painters |
| Localization | `intl`, `material_ui` | Azerbaijani (main), Russian and English, using ARB files. See §12 |
| Logging | `logging` | No `print` in committed code |
| Lints | `very_good_analysis` (dev) | Strict lints, so mistakes surface early |
| Testing | `flutter_test` (SDK), `mocktail` (dev), `integration_test` (SDK) | |
| App links (Phase 6) | `app_links` | `nush-app-cag.pages.dev/r/…` opens the recipe, handled by go_router |
| Photos (Phase 8) | `image_picker` | Camera and gallery for user recipes and cooked photos; resize and strip EXIF before upload (§13) |
| Food check on the phone (Phase 8) | `google_mlkit_image_labeling` | Free, offline, iOS and Android |
| Subscriptions (Phase 9) | `purchases_flutter` | RevenueCat |

Add the later packages only when their phase starts, and check on pub.dev that each still supports iOS and is maintained.

## 3. Folder structure

```
recipe_app/
├── CLAUDE.md                     ← rules for Claude Code (from this package)
├── docs/                         ← DESIGN.md, ROADMAP.md, ARCHITECTURE.md
├── design/screens/               ← HTML reference of each screen
├── assets/
│   ├── fonts/                    ← Onest.ttf, Inter.ttf
│   ├── images/
│   │   └── recipes/              ← original dish photos <recipe-id>.jpg + CREDITS.md. Only CREDITS.md goes into the app
│   └── seed/                     ← recipes.json and ingredients.json, the source of supabase/seed.sql. Not in the app
├── l10n/                         ← app_az.arb (main), app_ru.arb, app_en.arb
├── lib/
│   ├── main.dart                 ← 10 lines: bootstrap() and runApp
│   ├── bootstrap.dart            ← init Hive, Supabase, logging, error handlers
│   ├── app/
│   │   ├── app.dart              ← MaterialApp.router, theme, localization
│   │   ├── sync/                 ← `AccountSync`: when to sync, and which lists
│   │   ├── opening/              ← the opening at every start (animation 1): `OpeningSplash`
│   │   └── router/
│   │       ├── app_router.dart   ← GoRouter provider, all routes
│   │       ├── routes.dart       ← route names and paths as constants
│   │       └── shell_scaffold.dart ← glass tab bar + separate Search button (DESIGN §1c)
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_food_colors.dart ← colors for drawn food only
│   │   │   ├── app_palette.dart  ← ThemeExtension: our colors Material has no place for
│   │   │   ├── app_typography.dart
│   │   │   ├── app_spacing.dart  ← gaps, paddings, fixed sizes
│   │   │   ├── app_radii.dart
│   │   │   ├── app_shadows.dart
│   │   │   ├── app_mesh.dart     ← the mesh gradient's base and glow colors
│   │   │   └── app_theme.dart    ← ThemeData (Material 3) built from the above
│   │   ├── motion/
│   │   │   ├── app_curves.dart   ← smoothOut (default), softSpring, tapSpring, morph, settle, fly, glint
│   │   │   ├── app_durations.dart
│   │   │   ├── entrance_gate.dart ← holds every RiseIn while the opening covers the screen
│   │   │   └── reduced_motion.dart ← helper that reads disableAnimations
│   │   ├── widgets/              ← shared building blocks
│   │   │   ├── glass_surface.dart ← frosted glass for every floating surface (DESIGN §1b)
│   │   │   ├── mesh_background.dart ← shared mesh gradient behind light screens (DESIGN §0, colors in theme/app_mesh.dart)
│   │   │   ├── rise_in.dart      ← the one entrance of every screen: fade and rise
│   │   │   ├── pressable.dart    ← press-to-scale wrapper with a light spring back (29)
│   │   │   ├── glide_switch.dart (22)
│   │   │   ├── nush_badge.dart   ← the small logo the opening lands on (DESIGN §1f)
│   │   │   ├── sliding_pill_selector.dart (animations 6, 17, 21)
│   │   │   ├── progress_ring.dart  ← CustomPainter ring (13, 19, 26)
│   │   │   ├── rolling_number.dart (18)
│   │   │   ├── blur_swap.dart    ← AnimatedSwitcher with blur (14, 16, 27)
│   │   │   ├── draw_check.dart   (15)
│   │   │   ├── fly_to_target.dart  ← overlay fly animation (10)
│   │   │   ├── app_toast.dart    (24)
│   │   │   ├── recipe_photo.dart ← round real photo with ring, Hero and color fallback (DESIGN §1d)
│   │   │   ├── catalog_photo.dart ← one server photo: stand-in, fade-in, new tries
│   │   │   └── dish_stand_in.dart ← what is in a missing photo's place (DESIGN §1d)
│   │   ├── l10n/                 ← LocalizedText, app language, Azerbaijani search and sort
│   │   ├── errors/               ← Failure types, Result<T>
│   │   ├── photos/               ← dish photos from the server, their sizes, the cache and the new tries
│   │   ├── storage/              ← LocalStore: saves on the phone with Hive CE
│   │   ├── sync/                 ← keeps the phone's lists and the account the same (§13)
│   │   ├── utils/                ← formatters (kcal, grams, mm:ss)
│   │   ├── flags/                ← Feature enum and FeatureFlags (§13)
│   │   └── env/                  ← reads --dart-define values
│   └── features/
│       ├── onboarding/
│       │   └── presentation/ (welcome_screen.dart, widgets/)
│       ├── recipes/              ← Discover, search, recipe detail, favorites
│       │   ├── domain/
│       │   │   ├── entities/ (recipe.dart, kitchen.dart, meal_category.dart, ingredient.dart, recipe_step.dart, nutrition.dart)
│       │   │   ├── repositories/recipe_repository.dart   ← abstract
│       │   │   └── services/serving_scaler.dart, nutrition_calculator.dart, category_filter.dart
│       │   ├── data/
│       │   │   ├── dtos/ (recipe_dto.dart …)            ← JSON shapes
│       │   │   ├── sources/recipe_remote_source.dart
│       │   │   └── repositories/supabase_recipe_repository.dart
│       │   └── presentation/
│       │       ├── providers/ (kitchens_provider.dart, recipe_detail_controller.dart …)
│       │       ├── screens/ (discover_screen.dart, recipe_detail_screen.dart, search_screen.dart)
│       │       └── widgets/ (category_selector.dart, category_chip.dart, kitchen_chip_row.dart, recipe_hero_card.dart, ingredient_tile.dart …)
│       ├── cooking/              ← How to make (cooking mode)
│       │   ├── domain/ (cooking_session.dart, step_timer.dart)
│       │   └── presentation/ (cook_mode_screen.dart, cook_mode_controller.dart, widgets/)
│       ├── pantry/               ← ingredients at home
│       ├── nutrition/            ← diary, goals, rings, meal log
│       ├── planner/              ← weekly meal plan (v1.1)
│       ├── basket/               ← shopping list now, ordering later
│       │   ├── domain/ (shopping_item.dart, purchase_planner.dart, shopping_list_builder.dart, market.dart)
│       │   ├── data/
│       │   └── presentation/
│       ├── food_ai/              ← Phase 10: plate photo, fridge photo, idea from the pantry (AI)
│       ├── stories/              ← Instagram story cards and the share page (DESIGN §7)
│       ├── ordering/             ← v2.0 only, behind a feature flag
│       ├── profile/              ← account, settings, language
│       ├── community/            ← Phase 8: own recipes, profiles, follows, cooked posts, reports, families, challenges
│       └── subscription/         ← Phase 9: plan, paywall, RevenueCat
├── supabase/                     ← Phase 4: migrations/ (tables, RLS) and functions/ (Edge Functions, §13)
├── web/                          ← Phase 6: the nush-app-cag.pages.dev site on Cloudflare Pages
└── test/                         ← mirrors lib/ exactly
    ├── features/recipes/domain/nutrition_calculator_test.dart
    ├── features/basket/domain/shopping_list_builder_test.dart
    └── …
```

A feature may skip a layer it doesn't need. Onboarding has no data layer, for example. Features never import each other's `presentation`. If two features need the same thing, it moves to `core/` or into a shared domain entity.

## 4. State management (Riverpod)

- **Repositories** are exposed as providers: `@riverpod RecipeRepository recipeRepository(Ref ref) => SupabaseRecipeRepository(…);`. Swapping it changes this one line.
- **Read-only async data** uses `@riverpod Future<List<Kitchen>> kitchens(Ref ref)`.
- **Screen state with actions** uses `@riverpod class RecipeDetailController extends _$RecipeDetailController` and exposes methods such as `incrementServings()` and `toggleHave(id)`.
- **UI** uses `ConsumerWidget`. It calls `ref.watch` in `build` and `ref.read(...notifier)` in callbacks. It renders `AsyncValue` with `.when(data:, loading:, error:)`, and every screen has a designed loading and error state.
- **Local UI-only state**, such as an animation controller or the 3D tilt angle, stays in a `StatefulWidget`. Not everything belongs in Riverpod.
- **Persistence:** notifiers call repositories, and repositories write to Hive. Widgets never touch Hive.

## 5. Routing (go_router)

- `StatefulShellRoute` with our `TabStack` holds 4 branches: Discover `/`, Diary `/diary`, Basket `/basket` and Profile `/profile`. Each tab keeps its own back stack.
- Search is a page inside each tab (`/search`, `/diary/search`, …), so the tab bar with its text field stays on screen, and any `go` to another path closes it.
- Full-screen routes push above the shell: `/welcome`, `/recipe/:id`, `/recipe/:id/cook`.
- Route paths and names live in `routes.dart`. Never type a path string in a widget.
- Use custom transitions with `CustomTransitionPage`: the recipe detail uses a `Hero` for the dish photo (`tag: 'photo-${recipe.id}'`, with the `Recipe` passed as `extra` so the photo is there on the first frame), and cooking mode slides up.
- A redirect sends first-time users to `/welcome` (an onboarding-done flag stored in Hive).

## 6. Theming and design tokens

- `AppColors`, `AppTypography`, `AppSpacing`, `AppRadii`, `AppShadows`, `AppCurves` and `AppDurations` copy `docs/DESIGN.md` exactly.
- `ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: AppColors.olive).copyWith(...exact tokens...))`.
- Use `ThemeExtension` for tokens that Material doesn't have, such as `oliveLight`, `saffron` and `darkSurface`.
- Dark mode comes in Phase 6. Tokens are named by role (`surface`, `ink`), not by color, so dark mode is a second token set.

## 7. Motion rules

- Every animation in `docs/DESIGN.md` §4 is built from the shared widgets in `core/widgets/`, and its duration and curve come from `AppDurations` and `AppCurves`.
- A new page brings its content in with `RiseIn(order: …)`: header 0, the next block 1, and so on. When content must play again (another category or day), give it a new `key`.
- A page above the tabs is built with `stackedPage` (slides on an iPhone, fades on Android). A page with a cross is a `CoverPage` with `PullDownToClose`. A `HeroMode` belongs inside the page: Flutter doesn't see one in the route's transition. `ListHeroes` lets a list's photos fly only to the page above it, and a `Hero` that has to follow a swipe back needs `transitionOnUserGestures` on both pages.
- Springs (`softSpring`, `tapSpring`) go above 1: only for position and size, only after a touch. Opacity, blur and color use `smoothOut`.
- The opening lives above the router and finds the screen's `NushBadge` by itself. A screen that can be the first one shows one `NushBadge`; without it the olive just fades away.
- The phone's own start screen shows the same logo at the same size: `launch_logo.xml` on Android, `LaunchImage*.png` on iOS. If `AppTypography.logoOpening` changes, make them again.
- Every animation checks `MediaQuery.disableAnimationsOf(context)` and jumps to the end state when it is true.
- Dispose every `AnimationController`, and keep 60 fps. Profile with DevTools on a real Android phone before calling an animation done.
- Use `RepaintBoundary` around animated rings and the glass tab bar. Photos don't spin (DESIGN §1d).

## 8. Data and backend

- The domain entities match the roadmap's data model (`docs/ROADMAP.md` §Data model).
- Recipes come from Supabase through `SupabaseRecipeRepository`. The last loaded ones are saved on the phone and shown first. At each start the app asks only for `catalog_version`, a number that database triggers raise with every change, and downloads the list for the next start when it has changed. The list has no steps (they are most of a recipe's size): `recipeSteps(id)` loads them when a recipe opens and keeps the last 100 recipes' steps for cooking without internet. Long tables are read in pages of 1 000, the most the server sends at once. What comes after about 2 000 recipes is in `docs/ROADMAP.md` (Phase 6). The table `ingredients` also has hundreds that no recipe uses, for the users' own meals; the recipe list leaves them out, so they don't reach the pantry or the saved catalog. `assets/seed/recipes.json` is where recipes are written, and `tool/seed_to_sql.dart` turns it into `supabase/seed.sql`.
- Phase 4 uses Supabase with Row Level Security on every user table. Keys come from `--dart-define-from-file=env/dev.json`, which is git-ignored and never committed.
- Phase 7 market ordering calls go through a Supabase Edge Function, so market API keys never ship in the app.

## 9. Errors, logging, quality

- Repositories return a `Result<T>` (success or a `Failure` with a user-friendly message). Exceptions never reach widgets.
- `bootstrap.dart` sets `FlutterError.onError` and `PlatformDispatcher.instance.onError` to log errors. Add a crash reporter later.
- `analysis_options.yaml` includes `package:very_good_analysis/analysis_options.yaml`. `flutter analyze` must show 0 issues before every commit.
- Format with `dart format .`.

## 10. Testing strategy

| Level | What | Where |
|---|---|---|
| Unit | Nutrition calculator, serving scaler, shopping list builder (merge and pantry subtraction), step timer | `test/features/**/domain/` |
| Notifier | Controllers with a fake repository (`ProviderContainer` plus overrides) | `test/features/**/presentation/` |
| Widget | Each screen renders data, loading and error states, and fits in all three languages; buttons call the right methods | `test/features/**/presentation/` |
| Golden (optional) | Key widgets such as the recipe card and progress ring | `test/goldens/` |
| Integration | Happy path: welcome → discover → recipe → cook → log meal | `integration_test/` |

Rule: no domain logic is merged without a unit test.

## 11. Git workflow

- `main` is always runnable. Use one branch per task (`feat/recipe-detail`, `fix/timer-reset`).
- Use small commits with conventional messages (`feat: add servings stepper`).
- GitHub Actions (`.github/workflows/ci.yml`) runs the format check, `flutter analyze` and `flutter test` on every push. When it is green, GitHub opens the branch's pull request and merges it into `main` by itself. A draft is left alone, and one that changes a workflow file is merged by hand.

## 12. Languages

The app is in Azerbaijani (main), Russian and English.

- **Which language** (Anar, 2026-12-24): the phone's first language, when the app speaks it. Otherwise Azerbaijani when one of the phone's languages has the region Azerbaijan, and English elsewhere (`AppLanguage.forDevice`). The app follows the phone until the user picks a language in Profile; that choice is saved in Hive and wins. Welcome has no language switch.
- **Interface text** lives in `l10n/app_az.arb`, `app_ru.arb` and `app_en.arb`. `app_az.arb` is the *template*, the file the other two are checked against. A text missing in Russian or English falls back to Azerbaijani.
- **Recipe text** (names, titles, step tags and texts) is data, not interface. It is stored as `LocalizedText`, a plain Dart class where `az` is required and `ru` and `en` fall back to it. In JSON it is `{"az": "…", "ru": "…", "en": "…"}`, and in Supabase it is a `jsonb` column with the same shape.
- **Units, difficulty and diets** are stored as fixed codes (`sheet`, `medium`, `halal`), not as text. Their labels live in the ARB files, because units need plurals: Russian says 1 лист, 2 листа, 5 листов, which a `{az, ru, en}` map can't hold.
- **Numbers, dates and plurals** always go through `intl` with the current language. 1240 is `1.240` in Azerbaijani, `1 240` in Russian and `1,240` in English. Russian plurals need `one`, `few`, `many` and `other`.
- **Letters:** Dart's `toUpperCase`, `toLowerCase` and `sort` don't know Azerbaijani. `I` becomes `i` instead of `ı`, and Ç, Ə, İ and Ş sort after Z. Never use them on text a user reads or searches; use the helpers in `lib/core/l10n/`.
- **User-written text** (Phase 8: recipe names and steps, bios) is stored in the one language it was typed in, with `source_language`. `LocalizedText` puts the typed text in that field, and the other two fall back to it, so it shows as typed in every app language.
- **Layout:** Azerbaijani and Russian texts are often longer than the English ones in `design/screens/`, so text boxes never have a fixed width.

## 12b. Finding recipes on the server (2026-12-28)

- `recipe_index` has one row per recipe with everything a search asks for: calories, healthy, allergens, ingredient ids, search words in three languages, and the recipe as the app reads it (`card`). Triggers note the changed recipes and fill their rows again once, at the end of the transaction. Never write to it by hand.
- `search_recipes` is the one way in, for the app and for `food-ai`: words, filters, allergens, unwanted ingredients and the pantry, at most 100 rows a page. The next page starts after `next` of the last row.
- Allergens: an ingredient with `allergens` null makes the dish unknown, and unknown is never offered to someone with an allergy. An allergen code that isn't one of the 14 is an error, never ignored.
- The rules stand twice, in Dart for the phone and in SQL: `FoodSafety`, `HealthyCheck`, `PantryMatch`, `CategoryFilter`. **Change both together.** On 2026-12-28 they gave the same answer for all 218 recipes, 600 random food choices (also with unchecked ingredients) and 150 pantries.
- The app doesn't call it yet: with about 1 000 recipes the phone searches its saved list, also without internet. Before about 2 000 recipes, Search and Discover have to ask the server page by page, and the phone keeps only a part for offline use. That sends the user's allergens with the request, so the privacy policy has to say it first.

## 13. Community, AI and money (Phases 4 and 8–10)

These rules come from Anar's product rules in `docs/ROADMAP.md` (2026-12-19): free services only, a free limit stops a feature and never charges, food-only content, no ads.

**Feature flags and plan (Phase 4)**
- `core/layout/`: `WindowSize`, `ScreenFold` and `AppLayout`, the only places that decide between the phone, foldable and tablet layouts (DESIGN.md §3b). Never compare a screen width in a widget. `TwoPane`, `EvenGrid` and `ContentWidth` in `core/widgets/` place the content.
- `core/notices/`: the phone's notifications. `PhoneNotices` is the one way to the plugin, and `NoticeId` keeps the ids of the cooking timer and the goal notifications apart.
- `core/flags/`: a `Feature` enum and `FeatureFlags.isOn(feature)`, which combines the cached `feature_flags` row with the app's version and the user's plan. `accessTo(feature)` also tells *off* from *needs Plus*, for the paywall. Widgets ask `featureFlagsProvider` and never compare plans or versions themselves.
- Defaults are in the code and off, so a first start without internet, or a missing row, is safe.
- `profiles.plan` and `trust_level` are written only by Edge Functions with the service role. RLS refuses any update of them from the app. The app may read RevenueCat's customer info to unlock right after a purchase, but the server's plan is the truth.

**Accounts (Phase 4)**
- `AccountStore` (`profile/data/`) is the app's one answer to who is signed in. Every feature works without an account.
- The app may insert only `id` and `handle` into `profiles` (column grants), and reads only its own row.
- Deleting an account is the database function `delete_my_account()`, which can only delete its caller. Once users have photos (Phase 8) or sign in with Apple, an Edge Function must also delete the photos and take Apple's permission back.

**Sync (Phase 4)**
- The phone's lists stay the ones the app reads and writes; without an account nothing changes. `AccountSync` copies them to the account in the background.
- For each list the phone saves what the server last had (`SyncedCopy`). `RowMerge` compares the phone, that copy and the server, so it can tell a new row from one that was removed elsewhere. Changes are kept per row; when two phones change the same row, the later sync wins.
- A new list needs: a table with RLS (`user_id` points to `auth.users`, never to `profiles`), a `SyncedTable` in the feature's `data/`, two `StoreKey`s (the new copy also in `SyncedCopy`), and a line in `syncedTables`.
- The user's body (`BodyProfileStore`) is health data and stays on the phone on purpose: never synced, sent or logged. Only the goals made from it sync.
- Logging out leaves the lists on the phone. Another account gets only rows that were never sent.

**Profiles, following and recipes for followers (built 2026-12-23, `features/community/`)**
- The app never reads another user's rows. Everything about others comes from database functions (`public_profile`, `find_people`, `my_people`, `friend_recipes`), which give only public fields and check blocks. The policies of `profiles` and `own_recipes` stayed "only my own rows". `follows` and `blocks` have no policies at all.
- `own_recipes.visibility` is `private` or `followers`. A recipe is given to followers only when it is finished and has a photo (the view `shared_recipes`, `OwnRecipe.isPublished`).
- Friends' recipes are kept on the phone (`FriendRecipes`), and `recipesWithOwnProvider` has them as `by:<author>:<id>`. One that is no longer shared disappears, or stays hidden while the diary, plan or basket count it (`FriendMerge`). `UserRecipeId` tells ours, own and friends' recipes apart.
- Anyone who knows the `@name` can follow; there is no approval, and the texts say so. The switch for all of it is `community`.
- Profile photos: a 320 px square JPEG in the bucket `avatars`, at `<user id>/<random name>.jpg`. It is private since 2026-12-23: signed-in users open the photos with their key (`accountPhotoHeaders`), except those of blocked or hidden people. Google's name and photo are never given to others.

**"I cooked it too" (built 2026-12-23, `features/cooked/`)**
- One row per person and recipe in `cooked_posts`, so the count counts people. A new photo replaces the old one. The count is for everyone, also without an account; a photo only for the people who follow whoever took it, because nothing finds nudity yet.
- Nothing reads the table itself: `recipe_cooks`, `share_cooked`, `remove_cooked` and `cooked_total`. Photos are in the private bucket `cooked-photos` at `<user id>/<random name>.jpg`, resized on the phone like own recipes' photos, and checked for food with `FoodCheck`.
- A photo is reported or hidden as `cooked:<id>`; `is_reportable` says what may be reported. Removing a reported photo keeps the row without it, so sharing again doesn't undo a hiding. Deleting the account removes the photos first.

**Families (built 2026-12-23, `features/community/`)**
- Tables `families` and `family_members` without policies; database functions only, like following. A user is in one family at most, of 20 (`FamilyRules`).
- `own_recipes.visibility = 'family'` is given only to members (view `family_recipes`), through the same `friend_recipes` list as followers' recipes, so cooking, plan and basket work unchanged. `FriendRecipe.isForFamily` keeps them off Discover's Dostlardan; they are on the Family page.
- Without a family a `family` recipe is saved as private. Leaving (also by removal or account deletion) makes the member's family recipes private, hands the family to the longest member, and cancels the invite code.
- The owner invites with a 10-character code, valid 7 days, sent with the share sheet. `/family/join/:code` asks to join; the website's `/f/<code>` link opens it.
- Who may see a recipe of another person: `is_shared_with` (follower or family, minus blocks). Reports, photos and "I cooked it too" go through it. Cooked photos are still seen only by followers.

**Dish of the week and badges (built 2026-12-23)**
- `DishOfWeek` (`recipes/domain/`) picks one of our recipes from the Monday of the week, the same on every phone, so there is no table for it. It shows while `community` is on. With "only healthy dishes" it picks among those.
- `ProfileBadge.earned` (`community/domain/`) makes the badges from three numbers: shared recipes, `cooks_by` (dishes the person cooked and shared) and `cooked_total`. Nothing about badges is stored.

**Who may see what (Phase 8)**
- RLS on `recipes`, `cooked_posts` and their photos follows `visibility` and `status`: the author always; family members for `family`; followers for `followers`; everyone for `public`, and only when `published`. Blocked users see nothing of each other.

**Remixes (built 2026-12-23)**
- ⋯ on Recipe detail (`RecipeMenu`) → `openRemix` → `RemixMaker` fills the form. Nothing is saved until the user saves. The photo is never copied, and the remix starts as "Yalnız mən".
- `OwnRecipe.remixOf` (`RemixSource`: the recipe id and the author's `@name`) is in the columns `remix_of` and `remix_handle`. Others get the name from `remix_credit` on the server, never from the column: a blocked, hidden or deleted author is not named.

**Checks, reports and hiding (built 2026-12-23)**
- **Photo, on the phone:** `FoodCheck` (`own_recipes/data/`) asks the channel `nush/photo_labels` what is in the photo when a recipe is saved for others: `PhotoLabels.kt` (ML Kit, its model is in Google Play services) and `PhotoLabels.swift` (Vision). `FoodLabels` decides. Private photos are never looked at. A phone that can't tell lets the photo pass.
- **Words, on the server:** the table `blocked_words`. A shared recipe with one is hidden, not refused, because a refused row would stop the sync. `save_public_profile` and a new `@name` are refused (`BadWordsFailure`).
- **Reports:** the function `report` writes into `reports`. The reporter doesn't see the recipe any more, and a reported person is also blocked. Three open reports from different people hide it from everyone.
- **`hidden_content`** has everything others don't see, with the reason (`words`, `reports`, `removed`). Every function that gives something of others checks it. The author sees why (`hiddenContentProvider`, `HiddenText`). How Anar answers reports: `supabase/README.md`.
- Nothing finds nudity or violence by itself yet. Sharing with everyone must wait for that (ROADMAP Phase 8).

**AI calls and limits (Phases 8 and 10)**
- Every AI call goes through an Edge Function. Keys are Supabase secrets, never in the app and never in `env/dev.json`.
- Each function counts in `usage_counters` and refuses above a per-user daily cap and a global daily cap set under the provider's free quota. It answers `limit_reached`, which becomes `Failure.limitReached`, and every screen that uses AI has a designed state for it.
- Billing stays off on every provider account, so nothing can charge past a free plan.
- AI returns names and grams only. Calories always come from our ingredient table through `NutritionCalculator` (`PortionEstimate` → `Nutrition`, unit tested), and photo estimates are flagged as estimates in `MealLog`.

**Photos (Phase 8)**
- Resized on the phone to 1080 px on the long side, JPEG, with EXIF (and GPS) removed, before upload. At about 200 KB a photo, Supabase's free 1 GB holds about 5 000 photos; when the bucket is 90% full, uploads say to try later and Anar decides what comes next.
- Photos of our own recipes are in the public bucket `catalog-photos`, made by `tool/make_photos.dart`. The app keeps them without asking again; a photo uploaded under the same name raises `recipes.photo_version` (a trigger on `storage.objects`), which changes its address to `…jpg?v=2`.
- **Own recipes (built 2026-12-22, `features/own_recipes/`)** are in the table `own_recipes`, not in `recipes`: every phone downloads that one whole. Ingredients and steps are JSON columns, and only their author can read a row. Screens that open, cook or count a dish use `recipesWithOwnProvider` (ours and the user's finished ones, as `my:` + id). Screens that suggest dishes keep `recipeRepositoryProvider`, which has only ours. A recipe is a draft while its name, ingredients or steps are missing; nothing else marks it.
- The photo of an own recipe is a file on the phone (`OwnPhotoFiles`), and `OwnPhotoSync` copies it to the private bucket `recipe-photos` at `<user id>/<file>` after the rows are sent. Each new photo gets a new name. Deleting the account removes the photos first.
- Buckets for users: `recipe-photos`, `cooked-photos`, `avatars`. Deleting an account deletes its rows and photos.

**Subscriptions (Phase 9)**
- `subscription/data/`: RevenueCat through `purchases_flutter`; prices shown come from the store, never from code.
- Edge Function `revenuecat-webhook` checks RevenueCat's signature header and writes `plan` and `plan_until`.

**Website (Phase 6)**
- `web/` is plain HTML on Cloudflare Pages, made by `web/build.mjs` (Node, no packages): the landing page, privacy policy, terms, the invitation pages (`/i/<name>`, `/f/<code>`) and the recipe pages (`/r/<id>`). The recipe pages have **only our own recipes**, from the seed: users' recipes are for followers, so none has a public page. The invitation pages ask no server.
- **Links:** `core/links/` makes them (`NushSite`) and reads them (`LinkPath`); `LinkFollower` (`app/router/`) opens the page above the open one, and after sign-up opens an invitation again. They use `nush://` for now; `.well-known` files for `https://` links wait for the signing keys. Links show in the app only while the switch `web_links` is on.
