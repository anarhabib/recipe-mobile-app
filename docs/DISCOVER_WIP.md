# Discover (task 2.10): parked work in progress

Built on 2026-12-18 before the glass redesign (PR #6) was merged. Not finished: tasks 2.9a (glass and tab bar), 2.9b (real photos and numbers) and 2.9c (seed fixes) come first. When 2.10 starts again, rebase this branch onto `main`, adapt it, move the still-valid notes below into `docs/PROGRESS.md`, and delete this file.

## What exists on this branch

- Domain: `NutritionCalculator.perServing` and `TonightRecipe.pick` (`recipes/domain/services/`), with tests. The calculator gives Shah plov about 1,093 kcal per serving with today's seed.
- `DiscoverController` and `DiscoverState` (`recipes/presentation/providers/`): loads kitchens and recipes, keeps the picked kitchen, error state through a thrown `Failure` (now an `Exception`).
- Shared widgets in `core/widgets/`: `SlidingPillSelector`, `ProgressRing` (with `delay`), `FlyToTarget`, and `basketTargetProvider` (a `GlobalKey` that `NavPill` puts on the basket icon).
- Discover widgets in `recipes/presentation/widgets/`: header, search field, kitchen selector and chip, card stack with swap (7), tilt (8), like burst (9), + with fly (10), Cook this, today card, loading and error states. Sizes in `discover_layout.dart`.
- New ARB texts in all three languages (Anar still has to check the Azerbaijani), `AppDurations` for Discover, text styles `bodyStrong` and `captionSmallStrong`.
- Tests: 134 passing at the time (39 new).

## What the redesign changes

- The card shows `RecipePhoto` (2.9b) instead of the spinning `FoodPlate`; Hero tag `photo-${recipe.id}`.
- Surfaces become `GlassSurface` (2.9a); follow the new `design/screens/Home.dc.html`.
- `NavPill` is rebuilt in 2.9a: put `basketTargetProvider`'s key on the new basket tab icon.
- The today card uses the design's sample 1,240 / 2,100 kcal (constants in `DiscoverBody`). The new "real numbers only" rule forbids that: decide what to show instead.
- The tab bar gets its own Search button (DESIGN.md §1c). Check whether the new `Home.dc.html` still has a search field on Discover.
- Re-check every number after the seed fixes (2.9c).

## Things learned (move to PROGRESS)

- **Discover (2.10):** `DiscoverController` (`recipes/presentation/providers/`) loads kitchens and recipes and keeps the picked kitchen in a freezed `DiscoverState`. Widgets are in `recipes/presentation/widgets/`, with sizes in `discover_layout.dart`. Shared: `SlidingPillSelector`, `ProgressRing`, `FlyToTarget` and `basketTargetProvider` in `core/widgets/`. Domain: `NutritionCalculator.perServing` and `TonightRecipe.pick`.
- **Widget tests never load the real seed through the asset bundle.** The file is over 50 KB, so Flutter decodes it on a background isolate, which never finishes on the test's fake clock: the screen stays on loading. `testApp()` / `openApp()` in `test/app/open_app.dart` override the repository with `seededRecipeRepository()` (reads the file from disk). Pass `recipes:` for a failing or slow fake; overriding `recipeRepositoryProvider` a second time throws.
- **Riverpod 3 retries failed providers** with a timer. Test containers and `testApp` pass `retry: (_, _) => null`.
- **A `Failure` is an `Exception`**, so a notifier can `throw failure` (the `only_throw_errors` lint) and the screen shows Riverpod's error state.
- **Discover's plate spins forever**, so tests that open Discover with animations on can't `pumpAndSettle`. Pump fixed steps, and end with `pumpWidget(const SizedBox())`. A single long `pump` builds only one frame, so a page transition doesn't finish: pump in steps.
- **Finders on screens with many buttons:** scope them, for example `find.descendant(of: find.byType(NavPill), …)`. Kitchens are found by their Semantics label inside `KitchenSelector`.

## Decisions taken (re-check against the new design, then move to PROGRESS)

| Date | Decision | Why |
|---|---|---|
| 2026-12-18 | Serving scaler waits for Phase 3. `NutritionCalculator.perServing` was built in 2.10 (it replaces the old "wait for Phase 5") | The Discover card shows protein, carbs and kcal, and the numbers must be real. It matches the per-serving values above (Shah plov about 1,090 kcal) |
| 2026-12-18 | Discover greets with "Salam!" in `h1`, with no name, avatar or bell. Filters, "See all" and "5 of 24" are left out | No accounts, notifications, filters or list screen yet, and 24 would be a fake number. Without the avatar, the greeting is the screen's title |
| 2026-12-18 | The search field is a real `TextField` that doesn't search yet. Cook this is shown and does nothing until 2.11 | Both are central to the layout; Phase 3 adds search, 2.11 the recipe route |
| 2026-12-18 | Tonight's recipe is the kitchen's first recipe in file order (`TonightRecipe.pick`), and the kitchen starts as the first one | Simple and testable. A smarter pick can replace it later |
| 2026-12-18 | The heading is "Bu axşam: {kitchen} mətbəxi" / "На ужин: {kitchen} кухня" / "Tonight: {kitchen} kitchen", with `kitchen.name` | Nominative in every language, so the name needs no grammatical case |
| 2026-12-18 | A kitchen's small plate uses colors 0, 1 and 3 of its tonight recipe's `plateColors`, as the HTML does. The unpicked ring is color 1, the picked one olive (0.4 s, `AppDurations.kitchenRing`) | `Kitchen` has no colors of its own |
| 2026-12-18 | Kitchen labels shrink (`FittedBox`) when they don't fit their slot | "Azərbaycan" and "Азербайджан" are wider than a 66–72 px slot at 12 px. Tested at 360 and 390 px in all three languages |
| 2026-12-18 | The + button flies a saffron dot to the nav's basket icon, but adds nothing and shows no badge | Phase 3 owns the basket and its badge. The target is `basketTargetProvider`, a `GlobalKey` in `core/widgets/`, because features can't import `app/router` |
| 2026-12-18 | The like is kept only in the heart's own state | Favorites are saved in Phase 3 |
| 2026-12-18 | Today's card shows the design's 1,240 of 2,100 kcal, as constants in `DiscoverBody` | The Diary design uses the same numbers. Phase 3 logs meals and Phase 5 sets goals |
| 2026-12-18 | Discover's entrance rises (0.6 s, 24 px; delays 80, 140, 180, 300 ms) and today's ring and bar fill (1.2 s at 0.5 s) come from the HTML and are in `AppDurations` | Same rule as the other HTML-only times |
| 2026-12-18 | The 3D tilt uses a `Listener`, follows the finger while it touches, and is off with reduced motion | A `GestureDetector` would steal the screen's vertical scroll |
| 2026-12-18 | Small round buttons (heart, +) are 46 px drawings in a 48 px tap area | Same rule as decision 126 |
| 2026-12-18 | New text styles `bodyStrong` (15/600) and `captionSmallStrong` (12/600) | The kcal line and the kitchen labels |
