# Mise: progress and handoff

Each task is done in a new Claude Code session, and a new session remembers nothing from the last one. This file is the memory between them. The task list itself is in `docs/ROADMAP.md`; this file says where we stopped and what a new session must know.

## Where we are

- **Phase:** 2 (foundation and static UI)
- **Current task:** 2.10 Discover. 2.9a is done on `feat/glass-tab-bar`, 2.9b on `feat/real-photos` and 2.9c on `feat/seed-fixes`, each stacked on the one before. Design update 2 on 2026-12-18: the HTML screens are now in Azerbaijani with the Onest font, real dish photos (`assets/images/recipes/`, DESIGN.md §1d) and real per-serving numbers from the seed; photos don't spin.
- **Design update 1:** the design changed on 2026-12-18: frosted glass everywhere and a new icon-only tab bar with a separate Search button. See DESIGN.md §1b, §1c and animations 30, 32, 33, and `design/screens/NavBar.dc.html`. After it: 2.10 Discover.
- **Next step:** 2.10: rebase the parked `feat/discover` onto `feat/seed-fixes` and adapt it to the glass design (see `docs/DISCOVER_WIP.md` on that branch).
- **Done before this:** 2.1 to 2.8 merged into `main`; 2.9 Welcome done on `feat/welcome` (not committed yet).
- **Seed data:** `assets/seed/recipes.json` (5 kitchens, 10 recipes, 53 ingredients, corrected in 2.9c), listed as one file in `pubspec.yaml`. Its shape and rules are in `assets/seed/README.md`, and `test/assets/seed/` checks it (ids, references, three languages, believable nutrition, Shah plov as designed).
- **Recipe data layer:** `recipeRepositoryProvider` (in `features/recipes/data/repositories/`) gives a `RecipeRepository` with `kitchens()`, `recipes()` and `recipeById(id)`, each a `Future<Result<…>>`. Entities are in `features/recipes/domain/entities/`, `LocalizedText` in `core/l10n/`, `Failure` and `Result` in `core/errors/`, `parseHexColor` in `core/utils/`.
- **Glass and tab bar (2.9a):** `GlassSurface` (`core/widgets/`, with `GlassEdgePainter` and `OuterShadowPainter`) and its values in `core/theme/app_glass.dart`; shadows `AppShadows.glass`, `glassBar`, `glassTinted`. `ShellScaffold` puts `ShellBackdrop` (4 color circles) behind every tab and `GlassTabBar` at the bottom. The bar's parts are `NavPill`, `NavTab`, `NavCapsule`, `NavSearch`, `NavSearchField` and `NavFade` in `app/router/`, with sizes in `NavLayout`. `Pressable` has a `duration` for the lens press (32).
- **Photos and numbers (2.9b):** every recipe has `image` (`assets/images/recipes/<id>.jpg`), and `pubspec.yaml` lists the folder. `RecipePhoto` (`core/widgets/`) draws the round photo with its ring, optional `Hero` and a still `FoodPlate` while loading. `NutritionCalculator.perServing` (`recipes/domain/services/`) gives real per-serving numbers. Welcome reads Shah plov through `welcomeRecipeProvider` (`onboarding/presentation/providers/`).
- **Welcome (2.9):** `features/onboarding/presentation/` has `welcome_screen.dart` and its widgets; the picture's positions are in `welcome_layout.dart`. The app opens on `/welcome` every time until Phase 3 stores a "seen" flag in Hive. Start cooking and Skip use `goNamed(AppRoute.discover.name)`.
- **`lib/` today:** `main.dart`, `bootstrap.dart`, `app/app.dart` (`MaterialApp.router`), `app/router/` (`routes.dart`, `app_router.dart`, `shell_scaffold.dart`), `core/theme/`, `core/motion/`, `core/l10n/`, `core/errors/`, `core/utils/`, the recipes `domain/` and `data/` layers, and one placeholder screen per tab (`discover_screen.dart`, `diary_screen.dart`, `basket_screen.dart`, `profile_screen.dart`), each showing only its title.

## Environment

- Flutter 3.50.3 in `F:\dev\flutter`, Dart 3.14.3.
- Android SDK in `F:\dev\Android\Sdk`, JDK 21 in `F:\dev\jdk-21`, emulator `Pixel_8` in `F:\dev\Android\avd`.
- **Never install anything on drive C.** `PUB_CACHE` is `F:\dev\pub-cache` and `GRADLE_USER_HOME` is `F:\dev\gradle`, so package downloads already go to F.
- **Running the app:** start the emulator with `flutter emulators --launch Pixel_8`, wait for the Android home screen, then run `flutter run`. Right after a fresh start Android is busy for a few minutes, and the app can hang on the Flutter logo. Once it is calm, the app opens in about 4 seconds. Leave the emulator open while working.
- `Pixel_8` draws with the PC's graphics card (GTX 1060, driver 456.71 from 2020). The setting is in `F:\dev\Android\avd\Pixel_8.avd\config.ini`: `hw.gpu.enabled=yes` and `hw.gpu.mode=host`. If the screen ever goes black or shows glitches, close the emulator and set them back to `no` and `auto`.
- The PC has 16 GB of memory, and the emulator alone takes about 5 GB. Close the browser and other big programs while it runs.

## Git and GitHub

- Repo: https://github.com/anarhabib/recipe-mobile-app (public), linked as `origin`. `main` is pushed and is the default branch.
- **Never commit or push until Anar asks.**
- Each task has its own branch; task 2.3 was on `feat/theme-tokens`, now merged. Once a task is committed, ask Anar whether to merge its branch into `main`. Before starting a new task, run `git branch --no-merged main`. If it lists the last task's branch, `main` doesn't have that work yet, so start the new branch from the last one.
- After a task is merged, push `main` (only when Anar asks).

## Things to know before writing code

- **Material comes from its own package.** Import `package:material_ui/material_ui.dart`. `package:flutter/material.dart` is deprecated in this Flutter version, and its widgets and themes are different types, so mixing the two breaks theming.
- **Constructors use `new`, not the class name:** `const new({super.key});` instead of `const MyWidget({super.key});`. The strict rule `unnecessary_type_name_in_constructor` asks for it. Most tutorials still show the old form.
- Keep the packages in `pubspec.yaml` in A–Z order. A strict rule checks that too.
- `dart fix --apply` corrects many lint findings by itself. `dart fix --dry-run` shows them first.
- The starter code uses Dart *dot shorthands* (`.fromSeed(...)` instead of `ColorScheme.fromSeed(...)`). Both work.
- **Using the theme** (`lib/core/theme/`): text styles have no color, they take it from the theme. Change it with `copyWith(color: …)`. Read the colors Material has no place for with `AppPalette.of(context).saffron`.
- **Every new text style must set `height` and `letterSpacing`.** A value left out is inherited from the surrounding text, for example 1.5 line height from `body`.
- **Tomato is never a text color or a background for text.** Its contrast is 3.75:1 on our background and 4.16:1 under light text, and we need 4.5:1.
- **Fonts** are the original Google files, one per family with every weight. Don't replace them with `google_fonts` versions, which have no ə.
- **Using motion** (`lib/core/motion/`): times come from `AppDurations`, curves from `AppCurves`. For animations that play once, wrap every duration, delay and stagger in `ReducedMotion.duration(context, …)`.
- **Loops and reduced motion:** check `ReducedMotion.isOn(context)` and don't start the loop. `AnimationController.repeat` crashes with a zero duration.
- **`spring`, `softSpring` and `plateDrop` go above 1.** Never use them for opacity, blur or a `TweenSequence`, which crashes above 1. For fades next to a springy move, use `smoothOut`.
- **`flutter_animate` and reduced motion:** with zero durations the first frame is still invisible. `.animate(autoPlay: false, value: 1)` shows the end state from the first frame. Tested in a throwaway test.
- **Font licenses** are registered by `registerFontLicenses()` in `bootstrap.dart`, and a test checks that both load.
- **Languages** are set up by `l10n.yaml` and `generate: true` in `pubspec.yaml`. `flutter pub get` and `flutter run` rebuild `lib/core/l10n/generated/` from the ARB files, so after editing an ARB file, run `flutter pub get` before `flutter analyze`. The generated files are committed.
  - Read texts with `AppLocalizations.of(context).someKey`, from `package:mise/core/l10n/generated/app_localizations.dart`. No `!` is needed (`nullable-getter: false`).
  - Use `AppLocalizations.localizationsDelegates` and `AppLocalizations.supportedLocales`. They already use `material_ui`, so `flutter_localizations` is not needed.
  - Missing texts fall back to Azerbaijani, and Flutter's own buttons are translated too.
  - Always pass `locale:` to `MaterialApp`. Without it, Flutter follows the phone's language. `app.dart` passes `ref.watch(appLocaleProvider)`.
- **The app language** is `appLocaleProvider` in `lib/core/l10n/app_locale.dart`: a notifier that starts as `az`. Change it with `ref.read(appLocaleProvider.notifier).choose(AppLanguage.ru)`. `AppLanguage` (`core/l10n/app_language.dart`) holds the codes and each language's own name, which are not translated. Phase 3 saves the choice in Hive. In tests, `appLocaleProvider.overrideWithValue(const Locale('ru'))` still works for the notifier.
- **A method that only assigns its argument to `state`** trips the lint `use_setters_to_change_properties`. `choose(AppLanguage)` avoids it because it assigns `language.locale`, not the argument itself.
- **`animateOnce(context, delay: …)`** (`core/motion/animate_once.dart`) starts every one-time `flutter_animate` chain. With animations off it shows the end state and passes no delay: flutter_animate starts its delay timer even when `autoPlay` is false, which leaves a pending timer in tests.
- **flutter_animate doesn't cancel its delay timers** when a screen closes. A test that leaves Welcome with animations on must `pump(const Duration(seconds: 3))` before it ends.
- **The default test window is 800 × 600.** Drags and sizes in widget tests depend on it; set `tester.view.physicalSize` or measure widgets instead of using fixed numbers.
- **Loops** (`FloatingTag`, `PulseKnob`, `ChevronShimmer`) start in `didChangeDependencies` only when `ReducedMotion.isOn` is false. Keep a `CurvedAnimation` in a `late final` field and dispose it; one made in `build` adds a listener every frame.
- **Tests load the real fonts.** `test/flutter_test_config.dart` loads Onest and Inter before every test, so fit tests measure real text. Without it, every letter is a square as wide as the font size.
- **`openApp(tester, language:, route:, recipes:)`** in `test/app/open_app.dart` opens the app with animations off (`FakeAccessibilityFeatures(disableAnimations: true)`), optionally on another route. `testApp()` is the same app without pumping it, and `goTo(tester, route)` changes the route.
- **Widget tests never load the real seed through the asset bundle.** The file is over 50 KB, so Flutter decodes it on a background isolate, which never finishes on the test's fake clock: the screen stays on loading. `testApp()` / `openApp()` override the repository with `seededRecipeRepository()` (`test/app/`, reads the file from disk). Pass `recipes:` for a failing or slow fake; overriding `recipeRepositoryProvider` a second time throws.
- **Riverpod 3 retries failed providers** with a timer. `testApp` passes `retry: (_, _) => null`.
- **A `Failure` is an `Exception`**, so a provider can `throw failure` (the `only_throw_errors` lint) and the screen gets Riverpod's error state.
- **flutter_animate always starts a timer, even with zero delay.** A `.animateOnce` widget that first appears after data loads can leave a pending timer at the end of a test. Build animated wrappers from the first frame and swap only their child (see `WelcomeHero`).
- **Numbers in Azerbaijani:** `intl` writes `1.093` (dot), Russian `1 093` (no-break space) and English `1,093`. Tests format expectations with `NumberFormat.decimalPattern(language)` instead of typing them. Use it for any test that pumps `App`: Welcome's loops make `pumpAndSettle` time out otherwise. A test that plays the animations pumps fixed times and ends with `pumpWidget(const SizedBox())`.
- **Seeing a screen without the emulator:** a throwaway test with `matchesGoldenFile` and `--update-goldens` writes a PNG. Load `F:/dev/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf` with a `FontLoader('MaterialIcons')` first, or icons are boxes. Delete the test afterwards.
- **Testing "the phone's language":** `tester.platformDispatcher.localesTestValue = [...]`, and clear it with `addTearDown(tester.platformDispatcher.clearLocalesTestValue)`.

- **go_router 18 already uses `material_ui`**, so it finds our `MaterialApp` and builds Material pages by itself. No `pageBuilder` workaround is needed.
- **Routes** are the `AppRoute` enum in `lib/app/router/routes.dart`: `AppRoute.diary.path` for the path, `AppRoute.diary.name` for `goNamed`. Add a value when a screen task adds a route.
- **Tab screens have no `Scaffold`.** `ShellScaffold` gives the background and uses `extendBody: true`, so a tab's `SafeArea` / `MediaQuery.paddingOf(context).bottom` already includes the floating nav. Full-screen routes (Welcome, Recipe, Cook) need their own `Scaffold`.
- **Testing the nav:** tabs show no text, so a tab's name is found once (the screen title). `test/app/router/shell_scaffold_test.dart` finds tab bar buttons by their Semantics label with `_button(label)`. To check what a screen reader hears, use `find.semantics.byLabel(...)`: `find.bySemanticsLabel` matches `Semantics` widgets even inside `ExcludeSemantics`.
- **Shadows in screenshot tests are hard-edged:** the test renderer ignores the blur of `BoxShadow`. On the phone they are soft.
- **The tab bar is not lifted by the keyboard** (`bottomNavigationBar` stays under it), so `ShellScaffold` pads it by `MediaQuery.viewInsetsOf(context).bottom`. `containsSemantics` is deprecated: use `expect(tester.getSemantics(finder), isSemantics(...))`.

- **Freezed 4 with this Dart version** (tested in task 2.8): write `const factory({...}) = _Recipe;`, `factory fromJson(Map<String, Object?> json) => _$RecipeFromJson(json);` and, when the class has its own methods or getters, `const new _();`. The class is `abstract class Recipe with _$Recipe`. Tutorials show `const factory Recipe(...)`, which the lint rejects.
- **Enum constructors** are written `new(this.code);` without `const`: the lint `unnecessary_const_in_enum_constructor` says enums are always const.
- **Generated JSON code** reads snake_case keys (`build.yaml`: `field_rename: snake`) and runs in `checked` mode, so a wrong shape throws `CheckedFromJsonException`, which can be caught. Run `dart run build_runner build -d` after changing a freezed class. It also rewrites `app_router.g.dart` with Windows line endings: if `git status` shows it with no real diff, run `git checkout -- lib/app/router/app_router.g.dart`.
- **Recipe texts on screen:** `recipe.title.resolve(ref.watch(appLocaleProvider).languageCode)`. `LocalizedText` takes a plain language code, so the domain layer needs no Flutter.
- **Reading a `Result`:** `switch (result) { Ok(:final value) => …, Err(:final failure) => … }`. Screens map the failure type (`DataFailure`, `NotFoundFailure`) to ARB texts; a `Failure` has no user text.
- **Colors from data** are ARGB `int`s in the entities (`ingredient.color`, `recipe.plateColors`). A widget draws them with `Color(ingredient.color)`.
- **Testing with seed data:** `test/features/recipes/data/seed_fixture.dart` has small valid JSON builders and `FakeSeedBundle`, which feeds any text to `RecipeLocalSource(bundle: …)`.

## Decisions

| Date | Decision | Why |
|---|---|---|
| 2026-12-18 | Seed fixes applied (2.9c): Shah plov serves 6 (about 950 kcal per serving), 11 new ingredients, the lula chill step, and the corrected amounts and times. What differs from `SEED_FIXES.md` is listed at its top | Real recipes and numbers. The seed's own sum always wins over an estimate |
| 2026-12-18 | Poke is titled Hawaiian but stays in the Japanese kitchen; the black bean bowl is titled Tex-Mex in the Mexican kitchen | Anar's choice: the kitchen selector is designed for 5 kitchens |
| 2026-12-18 | The seed's calorie check counts fiber at 2 kcal per gram, and `carbs` always includes fiber (US style) | Spices and dried herbs (sumac, mint, pul biber) are mostly fiber, and their real values failed the plain 4-4-9 check |
| 2026-12-18 | The calculator test compares with estimates made outside the app, with 12% slack | Comparing with the app's own result would prove nothing |
| 2026-12-18 | `NutritionCalculator.perServing` is built in 2.9b, not Phase 5. The serving scaler still waits for Phase 3 | Welcome's tags must show real numbers. It was written on the parked `feat/discover` branch and brought over unchanged |
| 2026-12-18 | Azerbaijani numbers use `intl`'s `1.093`, not the HTML's `1 093` | DESIGN.md §2 says to format with `intl`, never by hand; ARCHITECTURE §12 also says Azerbaijani uses a dot |
| 2026-12-18 | Welcome's dish name comes from the seed (`recipe.title`); the ARB text `welcomeTagDish` is gone. The kitchen line stays in the ARB files | Photo, name and numbers all come from one recipe. "Azərbaycan mətbəxi" is fixed copy of this screen |
| 2026-12-18 | While a photo loads, or when there is none, `RecipePhoto` shows a still `FoodPlate` in the recipe's `plateColors` | DESIGN.md §1d. `FoodPlate` lost its spin and toppings; `WelcomeToppingsPainter` and its colors are deleted |
| 2026-12-18 | Welcome's tags are glass: plain glass for the light ones, ink glass at 78% for the calorie tag | `Main.dc.html` uses glass tags |
| 2026-12-18 | If the Welcome recipe fails to load, the photo area shows the drawn stand-in and the tags stay empty | Welcome must always work, and no number may be made up |
| 2026-12-18 | Glass falls back to a nearly solid fill (92%) without blur when the phone asks for high contrast (`MediaQuery.highContrastOf`). Detecting slow phones waits for profiling in Phase 6 | Flutter can't tell a low-end phone reliably; high contrast is the user's own request for readable surfaces |
| 2026-12-18 | Glass shadows are painted only outside the shape (`OuterShadowPainter`) | A normal `BoxShadow` under see-through glass shows as a gray smudge. CSS never draws it there |
| 2026-12-18 | The open tab's light olive fill is its filled Material icon at 18% under the outlined one | Outlined Material icons can't be filled. No custom icon painting |
| 2026-12-18 | The basket badge waits for Phase 3 | Nothing fills the basket before then. Its tomato background under white text is also below 4.5:1, so its colors must be checked when it is built |
| 2026-12-18 | The capsule squash (30) uses `easeInOut`, and only its slide uses `spring` | `TweenSequence` breaks with curves above 1 |
| 2026-12-18 | Both tab bar widths come from one animated value (pill = 274 − d, Search = 64 + d) | Their sum stays 350 while `softSpring` overshoots, so nothing overflows on a 360 px phone. On narrower phones the open width shrinks |
| 2026-12-18 | The search close button is drawn at 44 px in a 48 px tap area, and the field itself is 48 px tall | Flutter's `androidTapTargetGuideline` test asks for 48 |
| 2026-12-18 | The search field keeps the HTML's blur of 20 (token) instead of the HTML's 18, and the background circles use `tomato` instead of the HTML's `#F27A52` | One blur value and the palette from DESIGN.md §1b |
| 2026-12-18 | Where the HTML and the DESIGN.md catalog give different times or curves, the catalog wins. Springy curves in the HTML with 1.4 or 1.1 become `spring` | DESIGN.md is our spec, and a few shared curves look more consistent. If the Recipe plate (11) swings too far in task 2.11, try `plateDrop`, which is closer to the HTML |
| 2026-12-18 | Plates spin once per 48 s on every screen (replaced: real photos don't spin, DESIGN.md §1d). The HTML used 30 s on Discover and 60 s on Recipe | The catalog only names 48 s, and the plate is one shared widget |
| 2026-12-18 | Times that are only in the HTML, such as the small entrance delays on Discover, are added to `AppDurations` in that screen's task | No unused guesses in the tokens |
| 2026-12-18 | `h1` is 30 px everywhere | The design uses 28, 30 and 32 for the same kind of title. One size keeps the screens consistent |
| 2026-12-18 | Corner radii are in their own file, `app_radii.dart` | Our rule is one public class per file |
| 2026-12-18 | Radii of 16, 20 and 24 px in `design/screens/` use the nearest `AppRadii` token: `listCardSmall` (18) or `listCard` (22) | A 2 px difference is hard to see, and fewer sizes look more consistent |
| 2026-12-18 | Material's `error` color stays the red it generates, not tomato | Tomato is too light for error text |
| 2026-12-18 | Only `recipes/` has its layer folders from the start. Other features get `domain/`, `data/` and `presentation/` together with their first file | Avoids about 20 empty folders that only repeat the same explanation |
| 2026-12-18 | Languages are Azerbaijani (main), Russian and English. The app always opens in Azerbaijani, with a switch on Welcome and in Profile | Anar's choice. Rules are in `docs/ARCHITECTURE.md` §12 |
| 2026-12-18 | Headline font is Onest instead of Bricolage Grotesque | Bricolage has no ə and no Russian letters. Onest has both, has equal-width digits for the timer, and is only 4% wider |
| 2026-12-18 | Fonts are bundled from the start, and `google_fonts` is removed | Its Onest files have no ə. Bundling was planned before release anyway |
| 2026-12-18 | Recipe texts are stored in all three languages as `LocalizedText` | ARB files only hold interface text, and nobody can cook from steps they can't read |
| 2026-12-18 | Commits use GitHub's private email address, set for this project only | The repo is public |
| 2026-12-18 | The `public_member_api_docs` lint is off, and every other `very_good_analysis` rule is on | It demands a comment on every public member; our style rule is to comment only when the reason is not obvious |
| 2026-12-18 | `supabase_flutter` waits for Phase 4, and `fl_chart` waits until a chart needs it | No unused packages in the app |
| 2026-12-18 | `bootstrap.dart` doesn't start Hive yet. `Hive.initFlutter()` is added in the first task that saves something | No unused setup |
| 2026-12-18 | Until the router exists, `app.dart` shows a private placeholder with the Welcome tagline | Shows that the theme, font and language work. Task 2.6 deletes it |
| 2026-12-18 | The app language is a `Locale` provider with no setter yet | The switch comes in task 2.9; no unused code before then |
| 2026-12-18 | `AppRoute` lists only routes that have a screen (the 4 tabs). Welcome, Recipe and Cook are added in their tasks, and the redirect to `/welcome` waits for Hive | No unused code |
| 2026-12-18 | The bottom nav's olive pill slides between tabs (animation 30, added to DESIGN.md at Anar's request). `NavPill` and `NavItem` are in `app/router/`; items also have press feedback (29) | Anar asked for it in task 2.9. The pill's position is computed from the label width (`NavItem.openWidth`), so it needs no layout callbacks |
| 2026-12-18 | Glass redesign (Anar's request): every floating surface is frosted glass, and the bottom nav becomes an icon-only glass pill with Search as a separate round button. Nav icons become `explore_outlined`, `article_outlined`, `shopping_basket_outlined`, `person_outline` and `search`. Task 2.9a rebuilds `NavPill` and `NavItem` | Anar wanted the look of Apple's newest apps, with no words in the nav, and Search is the most used action |
| 2026-12-18 | Nav icons are Material outline icons (`home_outlined`, `schedule`, `shopping_basket_outlined`, `person_outline`), close to the HTML's line drawings (replaced by the glass redesign) | No icon package or custom painting for 4 icons |
| 2026-12-18 | Nav colors come from theme roles: `inverseSurface` (pill), `onInverseSurface` (icons), `primaryContainer` / `onPrimaryContainer` (open tab) | They are ink, surface, oliveLight and ink today, and dark mode can change them in one place |
| 2026-12-18 | Shared widgets are built in the first screen task that needs them | Each one can be seen working as soon as it is written |
| 2026-12-18 | The seed file copies the Supabase tables in snake_case, with each recipe's ingredients and steps nested inside it | One set of DTOs can read the seed now and Supabase in Phase 4 |
| 2026-12-18 | Units (`g`, `piece`, `sheet`, `tbsp`, `clove`), difficulty and diets are stored as codes, and their labels go in the ARB files with the screen that shows them. ARCHITECTURE §12 is updated | Russian units need plurals (лист / листа / листов), which a `{az, ru, en}` map can't hold |
| 2026-12-18 | Ingredients store real nutrition per 100 g, plus `grams_per_unit` for counted units and `fiber` for the Diary ring | Never fake numbers in a nutrition app. Calculated per serving, Shah plov is about 1,090 kcal (design: 640), pesto gnocchi 840 (560), poke 750 (510), black bean bowl 710 (590), lentil soup 470 (380). The design's figures are illustrative |
| 2026-12-18 | Fields the screens need were added to the data model: step `tag` and `ingredient_ids`, ingredient `color`, recipe `plate_colors` and `diets` | So screen tasks don't reopen the seed file. The ROADMAP data model table lists them |
| 2026-12-18 | Kitchens have `name` (cuisine: Azərbaycan / Азербайджанская / Azerbaijani) and `short_name` (selector label: Azərbaycan / Азербайджан / Azeri) | The selector slot is about 72 px at 12 px text, too narrow for Азербайджанская. Task 2.10 must test the fit in all three languages. Its heading "Tonight from Azerbaijan" can't be built from data in az or ru (Azərbaycandan, из Азербайджана need grammatical cases), so word it without declining the name |
| 2026-12-18 | Pesto gnocchi has no diet tags | Real parmesan uses animal rennet, so it is neither vegetarian nor halal |
| 2026-12-18 | Colors in the seed are `#RRGGBB` strings, not `AppFoodColors` names | Plates and dots are drawn from data, and Supabase recipes will bring their own colors. The no-hard-coded-colors rule is about widgets |
| 2026-12-18 | 10 recipes: the 5 on Discover, 4 Azerbaijani dishes named in the Diary (qutab, dolma, kuku, lula kebab) and menemen | Later screens point at real ids. Diary snacks (yogurt and honey, pomegranate and nuts) are not recipes yet |
| 2026-12-18 | Shah plov keeps 75 min although its step timers add up to 100 min. The same is true for the poke bowl | Both numbers are from the design; soaking and parallel steps explain it. No test requires the steps to fit in the total |
| 2026-12-18 | `Failure` holds no message, only its type and a `cause` for the logs | A message string would be hard-coded English. Screens map failure types to ARB texts |
| 2026-12-18 | `Failure` and `Result` each keep their subclasses in one file | Dart requires a sealed class's subclasses in the same library. The only exception to "one public class per file" |
| 2026-12-18 | Entities have no JSON code; DTOs in `data/dtos/` read the JSON and `toEntity()` builds the entity. `LocalizedText` is the one shared type with `fromJson`, because its JSON shape is the same everywhere | Domain stays free of JSON details, and Supabase can change the DTOs without touching screens |
| 2026-12-18 | Unit, difficulty and diet enums carry their `code` and a `fromCode` that returns `null`; the DTO turns `null` into a `FormatException`, and the repository into a `DataFailure` | Unknown codes from Supabase must not crash the app |
| 2026-12-18 | `RecipeIngredient` holds the whole `Ingredient`, joined by the repository. Steps keep plain `ingredientIds` | Screens show names, units and dots without a second lookup; step chips find them in `recipe.ingredients` |
| 2026-12-18 | `FakeRecipeRepository` catches `FormatException` and `CheckedFromJsonException`, but not the `FlutterError` of a missing asset | A missing bundled file is a build bug that should crash loudly, and the seed test proves the file loads. A failed load is forgotten, so the next request retries |
| 2026-12-18 | The repository has no kitchen filter: `recipes()` returns all, in file order | Ten recipes are filtered in a notifier in 2.10. Supabase can add a filtered query in Phase 4 if needed |
| 2026-12-18 | Serving scaler and nutrition calculator wait for Phases 3 and 5 (calculator replaced: built in 2.9b) | No unused code |
| 2026-12-18 | `recipeRepositoryProvider` lives in `data/repositories/`, and presentation providers may import it | Something must build the concrete repository. This is the one allowed presentation → data import; everything else in presentation uses only `domain/` types |
| 2026-12-18 | Welcome is the first screen on every start until Phase 3 | The redirect needs the Hive "seen" flag. Tests that need Discover open it with `openApp(route: AppRoute.discover)` |
| 2026-12-18 | `FoodPlate` is data-driven: a rim, a track ring and one wedge per color (optional weights). Welcome's toppings are its own `WelcomeToppingsPainter`, passed as `toppings` | 2.10 can pass `recipe.plateColors`; the detailed drawings stay with their screens |
| 2026-12-18 | Welcome's picture (plate and tags) is laid out at the design's 390 × 310 and shrinks with `FittedBox` on smaller phones. Text is in a normal `Column` that wraps | The art keeps its composition, and longer AZ/RU text never collides with it |
| 2026-12-18 | Positions and sizes of the Welcome picture live in `WelcomeLayout`, not `AppSpacing` | They place one illustration and are not part of the shared spacing scale |
| 2026-12-18 | The language switch and Skip are 48 px tall (`AppSpacing.tapTarget`), Android's tap size; 44 stays the minimum | Flutter's `androidTapTargetGuideline` test asks for 48 |
| 2026-12-18 | Start cooking is a real slider (animation 31): drag the knob past 70%, or tap. It fills the row next to the page dots | Anar asked for it: the design looks like a slider. The tap stays for screen readers |
| 2026-12-18 | The Welcome page dots stay, though pages 2 and 3 don't exist yet | Anar's choice: they get their role when the diet and calorie goal questions are added |
| 2026-12-18 | The splash tile uses `AppRadii.card` (32) instead of the HTML's 30 | Nearest token, as with the other radii |
| 2026-12-18 | The language switch has no slide animation, only press feedback | DESIGN.md §4 has no entry for it. `SlidingPillSelector` (2.10) could be used later |
| 2026-12-18 | The welcome tags show the design's example numbers (32 g, 540 kcal), formatted by `intl` (replaced by task 2.9b: real seed numbers) | They illustrate the app and are not the seed's Shah plov values |
| 2026-12-18 | Real photos for every dish, from Wikimedia Commons, in `assets/images/recipes/` with `CREDITS.md`. Drawn plates stay only as the fallback, and photos don't spin (DESIGN.md §1d). Profile gets an Image credits screen | Anar: no mock images, real food. Most photos are CC BY-SA, which requires credits in the app |
| 2026-12-18 | Every number on screen comes from the seed; the design HTML now shows seed values (Shah plov 1 093 kkal) | Anar: real calories and real ingredients |
| 2026-12-18 | Recipe research found fixes (Shah plov serves 6, poke is Hawaiian, gnocchi kcal 11% low, missing ingredients). They are task 2.9c, listed in `docs/SEED_FIXES.md` | Kept out of other tasks so seed tests change in one place |
| 2026-12-18 | The HTML screens use Azerbaijani copy and the Onest font | Azerbaijani is the main language; the design should look like the real app |

## If something looks broken

- **"No supported devices connected":** the emulator isn't running. Start it as described in Environment. Don't run `flutter create .` as the message suggests: it adds Windows and web versions that we don't need.
- **Emulator pop-up "Suggested minimum system RAM":** only a warning. Tick "Never show warnings" and press OK.
- **Many red errors such as "Target of URI doesn't exist" or "Undefined class 'Widget'":** the editor can't find the downloaded packages. Run `flutter pub get`, then in VS Code press Ctrl+Shift+P and choose **Dart: Restart Analysis Server**. If `flutter analyze` says "No issues found", the code is fine.

## Session log (newest first)

- **2026-12-18:** Task 2.9c done on `feat/seed-fixes`: every fix in `docs/SEED_FIXES.md` applied to the seed (11 new ingredients, walnuts gone, Shah plov for 6 at 120 min, a chill step for lula, Hawaiian poke and Tex-Mex bowl titles), and the seed tests updated. Welcome now shows the corrected Shah plov numbers. Analyze and all 121 tests pass. Anar still has to check the new Azerbaijani recipe texts.
- **2026-12-18:** Task 2.9b done on `feat/real-photos`: `image` in the seed for all 10 recipes, the photo folder in `pubspec.yaml`, `RecipePhoto`, a still `FoodPlate`, and Welcome with the real Shah plov photo and glass tags showing the seed's 33 q protein and 1.093 kkal per serving. `NutritionCalculator`, the seeded test repository and `Failure implements Exception` came from the parked `feat/discover`. Analyze and all 121 tests pass, including the photo and credits checks and the numbers in all three languages. Checked with a rendered screenshot.
- **2026-12-18:** Task 2.9a done on `feat/glass-tab-bar`: `GlassSurface`, the color circles behind the tabs, and the icon-only glass tab bar with the separate Search button that morphs into a field (animations 30, 32, 33). The old `NavItem` label pill is gone. 4 new texts in three languages (Anar still has to check the Azerbaijani: Resept axtar, Plov, mərci, reyhan…, Axtarışı bağla, {tab} bölməsinə qayıt). Analyze and all 106 tests pass (11 new), including tap sizes and fit at 360 and 390 px in all three languages. Checked with rendered screenshots, not yet on the emulator.
- **2026-12-18:** Task 2.9 done on `feat/welcome`: `appLocaleProvider` notifier and `AppLanguage`, `Pressable` and `FoodPlate`, `animateOnce`, the Welcome screen with animations 1–5 and the AZ / RU / EN switch, the `/welcome` route as first screen, and tests that load the real fonts. At Anar's request also: a sliding bottom-nav pill (30) and a slide-to-start knob (31), both added to DESIGN.md. Analyze and all 95 tests pass (24 new), including fit tests at 390×844 and 360×640 in all three languages. Checked with rendered screenshots and animation frames (the plate is 300 px on a 390 px phone), not yet on the emulator. Anar still has to check the new Azerbaijani texts.
- **2026-12-18:** Task 2.8 done on `feat/recipe-data-layer`: `LocalizedText`, `Failure` / `Result`, `parseHexColor`, 6 entities and 3 enums, 6 DTOs, `RecipeLocalSource`, `FakeRecipeRepository` and `recipeRepositoryProvider`, plus `build.yaml`. Analyze and all 71 tests pass (40 new). No screen changes.
- **2026-12-18:** Task 2.7 done on `feat/seed-data`: `assets/seed/recipes.json` (5 kitchens, 10 recipes, 42 ingredients, all texts in az/ru/en), its README, and 11 tests in `test/assets/seed/`. Units are codes, nutrition is real (see Decisions). ROADMAP data model and ARCHITECTURE §12 updated. Analyze and all 31 tests pass. Anar still has to check the Azerbaijani recipe texts.
- **2026-12-18:** Task 2.6 done on `feat/router-nav`: `AppRoute` enum, GoRouter provider with `StatefulShellRoute.indexedStack`, the floating pill nav, 4 placeholder tab screens and the nav labels in three languages (Anar still has to check the Azerbaijani: Kəşf, Gündəlik, Səbət, Profil). `_StartPlaceholder` is gone. Analyze and all 20 tests pass, including tap target size and a 390 px fit test in all three languages. Checked on the emulator.
- **2026-12-18:** Task 2.5 done on `feat/app-start`: `main.dart`, `bootstrap.dart` (logging, error handlers, font licenses), `app/app.dart`, the three ARB files and `appLocaleProvider`. The counter demo is gone. Analyze and all 14 tests pass. On the emulator, the app opens with the Azerbaijani tagline in Onest. Anar still has to check the Azerbaijani text.
- **2026-12-18:** Task 2.4 done on `feat/motion-tokens`: `AppCurves`, `AppDurations` and `ReducedMotion`, with tests. Analyze and all tests pass. Nothing changes on screen yet.
- **2026-12-18:** Task 2.3 done on `feat/theme-tokens`: both fonts and all of `lib/core/theme/`, with tests. Checked on the emulator that `Hər mətbəx`, Russian text, font weights and timer digits look right. Merged into `main` and pushed to GitHub.
- **2026-12-18:** Task 2.2 done: folders from `docs/ARCHITECTURE.md` §3, each with a short README. Anar asked not to be stopped after every step, so do a task's steps in a row and explain at the end. Committing still waits for Anar.
- **2026-12-18:** Read all docs and designs. Added the Dart code style rules, the three-language rules and this handoff. Linked the GitHub repo. Task 2.1 done: app packages, developer tools and strict lints; analyze, test and an Android debug build pass. The first build installed Android SDK Platform 35 and CMake 3.22.1 on drive F. All work is committed, and every commit uses GitHub's private email address.
