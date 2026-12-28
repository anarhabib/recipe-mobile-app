# Nush: design spec for Flutter

The source of truth is the design canvas: https://claude.ai/artifact/3fxSCf2mJEFb5w4gNyqUtM
The HTML source of every screen is in `design/screens/` (from the project root). These files are a reference for layout and motion. They are not Flutter code. Use them to read exact sizes, colors and copy.

Phone frame: 390 × 844 logical px, which maps 1:1 to Flutter logical pixels. There is no fake status bar: content starts 58 px from the top, so use `SafeArea` plus about 12 px of padding.

## 0. Style direction (v3, 2026-12-18): photo-led and clean

Anar's reference: real food photos carry the design, on a calm off-white page. This section wins over anything older below.

- **Photos are the hero.** Welcome is four pages, each one full-screen photo with a white headline over it (§5). Discover is a deck of large photo cards to swipe (§5; 330 px tall), and its *See all* page is a column of them (radius 30, about 250 px tall) with the title in white at the top left, a white 52 px circle with an ↗ arrow at the top right, and a small dark-glass pill at the bottom left (`746 kkal · 20 dəq · 40 q zülal`). The shade behind the title stays at 57% for the top 96 px (a two-line title and the kitchen line), so the small white text keeps 4.5:1 on bright photos. Recipe detail has a full-width photo header (§1d).
- **One design language on every screen** (Anar, 2026-12-18): every light screen (Discover, the Recipe sheet, Diary, Basket, later Profile) has the same soft mesh gradient background, three large radial glows on `#F4F5F1`: saffron `#F3BE5E` top right, sage `#BFD06A` middle left, peach `#F09A7C` bottom right, each fading to transparent at about 72%. No hard-edged color circles.
- **Cards and chips are light glass** on that gradient (white 46–50%, blur 20–22, 1 px white line at 75%), so the glass is always visible. In Flutter: one shared `MeshBackground` widget (a `DecoratedBox` with three `RadialGradient`s) behind every light screen, and `GlassSurface` for cards. Selected chips and the main button are ink; secondary buttons are light glass with ink text; on dark photo screens (Welcome, How to make) the main button is white with ink text.
- **Dark glass over photos and for strong cards:** buttons, pills and sheets that sit on a photo are dark glass (`rgba(30,32,26,.42–.58)`, blur 16–20, 1 px white line at 18–22%). The tab bar is dark glass (§1c). Light glass cards on light pages are replaced by white cards.
- **Type:** headlines mix weights, a light line and a bold line (`Hər istəyə` 400 / `dadlı reseptlər` 800, Onest 32). White headline on Welcome is Onest 40, weights 600 and 800.
- **Accents:** ink `#18200C` for selected chips and main buttons, white circles for icon buttons, olive and saffron only for small accents (the Diary ring card, the logo dot).
- **Round photo chips** (34–50 px, white 2 px ring) sit inline in headlines and in the category chips.

- **Motion (v4, 2026-12-20, Anar's reference video):** calm, never toy-like. Things start quickly and stop softly; **a very light spring only where a finger touched** (Anar's choice, 2026-12-20): a released button, a sliding pill, the tab circle, the switch, the heart, the basket badge and a card let go. It goes past its place once, by 1–5 px. The opening's logo also rises a little above its place and sits down. Entrances, pages and sheets never spring; nothing wobbles or spins. Content enters by fading in while it rises 16 px, one block after another. Buttons shrink about 3% while pressed. State changes swap numbers with a short blur. Only the Cook timer's dot loops. Main action buttons are **ink with a white arrow knob** on light screens and white on photo screens; never saffron or colored fills.

## 1. Colors

| Token | Hex | Used for |
|---|---|---|
| `background` | `#F4F5F1` | App background (calm off-white, v3) |
| `surface` | `#FFFFFF` | Cards, inputs, light buttons (v3) |
| `line` | `#E9EBE4` | 1 px card and chip borders (v3) |
| `ink` | `#18200C` | Main text, dark buttons, nav bar, Cook mode background |
| `muted` | `#5C6650` | Secondary text (passes 4.5:1 on background) |
| `olive` | `#4E6A0F` | Primary brand color, hero card, primary buttons |
| `oliveLight` | `#C9D77A` | Selected pills, active nav item, rings |
| `oliveTint` | `#DCE6C2` | Small tinted fills (no longer a background blob) |
| `track` | `#E4E9D6` | Progress tracks, dividers |
| `saffron` | `#F0A830` | Accent: + button, timer, badges |
| `tomato` | `#D9481C` | Accent: notification dot, fat bar, logo dot |
| `darkSurface` | `#2C3620` | Chips and buttons on dark screens |
| `darkTrack` | `#3A4628` | Tracks on dark screens |

Food illustration colors: rice `#F4EBD3`, greens `#5E8A22`, tomato `#E2502A`, avocado `#C9D77A`, carrot `#F29A38`, lamb `#8A4B2A`.

Do not use gradient fills, emoji (except in the playful note, §5) or colored left-border cards. The soft color circles behind the glass are solid shapes; the blur makes them soft.

```dart
class AppColors {
  static const background = Color(0xFFF4F5F1);
  static const surface = Color(0xFFFFFFFF);
  static const line = Color(0xFFE9EBE4);
  static const ink = Color(0xFF18200C);
  static const muted = Color(0xFF5C6650);
  static const olive = Color(0xFF4E6A0F);
  static const oliveLight = Color(0xFFC9D77A);
  static const oliveTint = Color(0xFFDCE6C2);
  static const track = Color(0xFFE4E9D6);
  static const saffron = Color(0xFFF0A830);
  static const tomato = Color(0xFFD9481C);
  static const darkSurface = Color(0xFF2C3620);
  static const darkTrack = Color(0xFF3A4628);
}
```

### Dark mode (2026-12-22)

The app follows the phone's setting. Screen `#12160D`, text `#EEF1E6`, muted `#A7B096`, accent `oliveLight` `#C9D77A`, tomato `#F27A52`. The mesh keeps its three glows at 16%. Glass cards are the dark surface `#2A3022` at their usual opacity, with a 12% white edge and no shadow. Main buttons and the selected chip turn light (`#F4F5F1`) with ink text. Tab circles are light glass at 14%, the open one stays white. Photos, Cook mode and Welcome don't change. Reference: `design/screens/DarkMode.dc.html`.

## 1b. Glass material (frosted glass like Apple's)

**v3 update:** glass is now used only where something sits on a photo (buttons and pills on photos, sheets over the photo header) and for the tab bar. Cards on the light page are solid white (§0), and the soft color circles behind the tabs are removed.

Every floating surface is frosted glass: cards, chips, buttons, sheets and the tab bar. Glass only shows when there is color behind it, so every light screen has 3–4 large, soft color circles in the background (oliveLight, saffron and tomato at 40–80% opacity), placed behind the content.

| Token | Value |
|---|---|
| `glassLight` fill | `#FBFCF7` at 55% opacity (sheets 72–74%, toasts 72%) |
| `glassDark` fill | `#FBFCF7` at 8% opacity (on dark screens such as Cook mode) |
| Blur | sigma 20 (CSS `blur(20px) saturate(180%)`) |
| Border | 1 px white at 72% opacity on light glass, 14% on dark glass |
| Highlight | 1 px white inner line along the top edge, at 90% opacity on light glass, 16% on dark glass |
| Shadow | `0 10 28` with ink at 10% opacity |

```dart
/// Frosted glass surface. Wrap any card, chip, button or sheet in it.
class GlassSurface extends StatelessWidget {
  const GlassSurface({super.key, required this.child, this.radius = 24, this.dark = false, this.opacity});
  final Widget child;
  final double radius;
  final bool dark;
  final double? opacity;

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surface.withValues(alpha: opacity ?? (dark ? 0.08 : 0.55));
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withValues(alpha: dark ? 0.14 : 0.72)),
          ),
          child: child,
        ),
      ),
    );
  }
}
```

**Tinted glass buttons.** Primary buttons keep their color so they stay easy to spot and readable, but they are glass too: the fill is the button color at 86–90% opacity (ink, olive, saffron or oliveLight), with a 16 px blur, a 1 px white border at 38%, a white highlight along the top edge at 50%, and a faint dark line along the bottom edge. This is how Apple's prominent buttons look. Plain glass is for everything else.

Adapt the sample to this project's style before using it: import `package:material_ui/material_ui.dart`, write the constructor as `const new(...)`, and read colors from the theme tokens.

Performance: `BackdropFilter` is expensive. Wrap each glass widget in a `RepaintBoundary`, and avoid stacking glass on glass. On low-end Android phones, fall back to the same color at 92% opacity with no blur (the check lives in `GlassSurface`).

## 1c. Tab bar (glass, with Search as a separate button)

**v3.1 update (Anar's reference, 2026-12-18): four tab circles on a light glass bar, and Search as a separate circle with no bar behind it.** The bar is 266 × 68 with radius 34: **concentric corners**, outer radius = circle radius 29 + padding 5, with the same 5 px gap on every side; light frosted glass (`rgba(255,255,255,.22)`, blur 24, saturate 180%, 1 px white line at 55%, soft shadow), 24 px above the bottom, Inside it sit the four tab circles, each **58 px**, 8 px apart. The Search circle (68 px, as tall as the bar, the same circle glass) stands alone at the right end of the 350 px row. Each inactive circle is its own frosted glass (`rgba(46,44,36,.34)`, blur 18, saturate 170%, 1 px white line at 38%, soft shadow) with a **thin white line icon** (1.7 px stroke). The active tab is a **solid white circle** with the icon in ink; that white circle slides from tab to tab (animation 30, no squash, a very light spring). The Basket count badge sits on its circle's top-right. **Search morph:** the other three tab circles shrink to 0 and fade, the bar shrinks to hold just the active circle (68 px), and the Search circle stretches into a 270 px white field. Flutter: a `GlassSurface` bar holding a `Row` of `GlassSurface` circles in a `Stack` with an `AnimatedPositioned` white circle behind the icons. Everything below that says "pill" or "capsule" is replaced by this.

Shared component: `design/screens/NavBar.dc.html`. It is used on Discover and Diary in the HTML; in the app it is part of `ShellScaffold`, so every tab has it.

- **Glass pill** 274 × 64, radius 32, with 4 icon-only tabs and no text labels: Discover (compass, `Icons.explore_outlined`), Diary (journal, `Icons.article_outlined`), Basket (`Icons.shopping_basket_outlined`) and Profile (`Icons.person_outline`); Search is `Icons.search`. Icons are 27 px with a 2 px stroke. Each tab still has an accessibility label (`Semantics(label: ...)` / `tooltip`).
- **Active tab:** a glass capsule tinted oliveLight at 62%. The icon turns olive with a light olive fill, grows to 1.06, and a 5 px olive dot appears under it. The capsule slides between tabs (animation 30). The Basket tab shows a tomato count badge.
- **Search** is the most used action, so it gets its own **separate 64 px glass circle**, tinted olive at 88% with a white icon, 12 px to the right of the pill. Total width is 350, sitting 28 px above the bottom.
- **Search morph:** tapping Search shrinks the pill to a 64 px circle that shows only the active tab's icon (tap it to go back). At the same time, the Search circle stretches to 274 px and becomes a search field with a close button. Width animates over 0.4 s with smoothOut (animation 33).

## 1d. Real photos (no drawn or mock food pictures)

Since 2026-12-18 every dish is shown with a **real photo**. Drawn plates and stock or AI-generated images are not used for dishes. AI may only clean up the background, plate and light of a real photo (see CLAUDE.md, "Real food only").

- **Files:** the originals are `assets/images/recipes/<recipe-id>.jpg` (for example `shah-plov.jpg`), 960 px on the long side. The app loads them from our server in two sizes: 720 px for cards and smaller, 960 px for photos as wide as the screen. Credits and licenses are in `assets/images/recipes/CREDITS.md`. A new photo is added only with its credits row, and only with a license that allows commercial use (CC0, CC BY, CC BY-SA).
- **Shape:** a circle with `BoxFit.cover` and a 6 px `AppColors.paper` (#FBFCF7) ring (8 px on Welcome), with the plate's soft olive shadow. Small thumbnails (Diary meals, kitchen selector, Basket groups) are 34–44 px: circles, or 14 px rounded squares in the Diary.
- **No spin.** A spinning photo looks wrong, so the endless plate spin is gone. Entrances keep their scale and fade (animations 2 and 11) without rotation.
- **Recipe detail is the exception: a full-width photo header** (Anar's choice, 2026-12-18). The photo fills the top 420 px edge to edge with `BoxFit.cover`, a soft dark gradient at the top keeps the glass back and basket buttons readable, and the glass sheet with the title starts at 384 px, overlapping the photo with its 36 px top corners. No ring and no circle there.
- **Hero:** the photo flies from the Discover card (30 px corners) to Recipe detail (full width) with `Hero(tag: 'photo-${recipe.id}')`.
- **Loading:** `CatalogPhoto`, with `decodeWidth` set to the shown size × device pixel ratio for small photos. The photo fades in (47). While loading, `DishMesh` stands in: the opening's olive with soft glows in the dish's own lively `plateColors`.
- **Missing photo:** nothing looks broken. On the same `DishMesh`, the white line icons of the dish's three heaviest ingredients rise in on light round glass (`DishStandIn`, 48). Boxes under 120 px show only the mesh. The app tries again after 5, 15, 30 and then every 60 s, and when the user comes back (`PhotoAttempt`).
- **At the start** the olive logo screen stays until the first screen's photos are there. One or two missing ones don't hold it back (`OpeningLoad`). Someone who used the app before sees what is saved on the phone, also without internet; only with no photo at all does the olive stay (Anar, 2026-12-20).
- **No photo yet (Anar, 2026-12-28):** a recipe published without a photo shows `NoPhotoArt`: our own drawing of an empty plate with a crossed-out camera on a light background, with no text. It is never a picture of food. A real photo is looked for first, and replaces it from the admin panel.
- **Credits:** CC BY and CC BY-SA need the author and license in the app. Profile has a Photo credits screen (§5) that reads `CREDITS.md`.
- In the HTML screens the photos load from the design tool's `/_blob/...` addresses. In Flutter use the files above.

## 1e. Ingredient icons

Every ingredient row starts with a line icon (22 px, ink) on a 36 px tile tinted with the ingredient's own color at 45%. Icons are 24 px SVGs with a 2 px round stroke from Lucide and Tabler, plus a few drawn in the same style, in `assets/icons/ingredients/` (sources and licenses in its README). No emoji, and no drawn food for dishes: those stay real photos. The chips on How to make show the same icon (18 px, white) without a tile.

## 1f. Logo (Nush, 2026-12-19)

The app is called **Nush**, from *nuş olsun*. The logo is the lowercase word `nush` in Onest 800 with a round **saffron** dot after it, like the end of a sentence. In the app it is `NushLogo` (`core/widgets/nush_logo.dart`), drawn as text so the bundled font renders it; screen readers hear "Nush".

- Colors: ink or white word, saffron `#F0A830` dot. On olive `#4E6A0F` the word is paper `#FBFCF7`. In one-color print the dot takes the word's color.
- **Logo badge** (`NushBadge`, 2026-12-20): the white wordmark at 15 px on a small olive pill, 28 px tall. It is the opening animation's landing place (1), so it stands quietly at one side: top left on Welcome, top right on Discover next to the greeting. Never bigger than this.
- App icon: an olive square with the whole paper `nush.` wordmark and the saffron dot (Anar, 2026-12-24; before it was only `n.`). Android uses an adaptive icon (olive background, the mark as foreground and monochrome); iOS uses the full square. The status bar icon stays `n.`, because the word can't be read at 24 dp.
- Files (the word outlined from Onest 800): `design/brand/` holds `nush-logo.svg`, `nush-logo-white.svg`, `nush-logo-on-olive.svg`, `nush-logo-mono.svg`, `nush-app-icon.svg` and a 1024 px PNG. Design canvas: https://claude.ai/artifact/553vBMPthYhV42XgJKbVNq

## 2. Typography

Both fonts are bundled in `assets/fonts/`. Don't load them with the `google_fonts` package: the Onest files it downloads have no ə.

- **Display:** Onest, weights 700 and 800, with tight letter spacing. The HTML screens now use Onest too, with Azerbaijani text, real dish photos and per-serving numbers from `assets/seed/recipes.json`.
- **Body:** Inter, weights 400, 500 and 600.

| Style | Font | Size / line height | Weight | Letter spacing |
|---|---|---|---|---|
| hero (Welcome headline) | Onest | 40 / 1.08 | 600 and 800 | -1.4 |
| h1 (screen title) | Onest | 28–32 / 1.05 | 800 | -1 |
| cardTitle | Onest | 26 / 1.05 | 700 | -0.5 |
| h2 (section) | Onest | 18 | 700 | 0 |
| timer | Onest | 58 / 1 | 800 | -2, tabular figures |
| body | Inter | 15 / 1.5 | 400 | 0 |
| label | Inter | 14 | 500–600 | 0 |
| caption | Inter | 12–13 | 400–500 | 0 |

The copy in the HTML is Azerbaijani, the app's main language, and matches `l10n/app_az.arb` and the seed. Russian and English texts can be longer, so let text wrap and never give a text box a fixed width.

**Numbers in Azerbaijani:** thousands are split with a space (`1 093 kkal`), units are `q` (gram), `kkal`, `dəq` (minute), `porsiya`. Format with `intl` `NumberFormat` for the app's locale, never by hand. Every calorie or macro on screen is calculated from the seed (per serving), never typed into a widget.

## 3. Spacing, radius, sizes

- Screen side padding is 20 px (24 px on Welcome and Cook). Gaps come from the scale 6, 8, 10, 12, 14, 16, 18, 22.
- **Concentric radius rule (v3.1, required everywhere):** when a rounded thing sits inside a rounded container near its corner, **outer radius = inner radius + gap**, where gap = the container's padding **plus its border width**. The gap must be the same on every side the inner thing touches. Examples in the design:
  - Tab bar: circles 58 (r 29), border 1 + padding 4 = gap 5, so bar radius 34 and height 68.
  - Week strip (Diary): day pill r 18, gap 6, strip radius 24.
  - Diary meal row: photo r 14, gap 9, row radius 23. Recipe ingredient row: swatch r 12, gap 11, row radius 23.
  - Discover photo card r 30: arrow knob 44 (r 22) at inset 8; info pill 34 tall (r 17) at inset 13.
  - Ink CTA 60 tall (r 30) with a 44 knob (r 22) at inset 8. Welcome CTA: plain white pill, 56 tall.
  - Category chip 44 (r 22): photo 34 (r 17), border 1 + padding 4.
  - Basket list: pill r 18, gap 18, radius 36. Island toast: icon r 18, gap 11, radius 29.
  In Flutter, compute it instead of typing it: `outerRadius = innerRadius + padding + borderWidth` (add a helper `AppRadii.concentric(inner, gap)` in `lib/core/`).
- Radius scale otherwise: chips and pill buttons 999 (stadium), bottom sheets 36 (top corners only).
- Touch targets are at least 44 px. Round icon buttons are 46 px, the main CTA is 56 px tall, and nav items are 48 px.
- **Empty states** (`EmptyNote`, `core/widgets/`): where content isn't there yet (nothing saved, nothing found), a 64 px olive-tint circle with an icon of what belongs there (28 px), one centered sentence and, when there is a next step, an ink pill button. No new animation: the page brings it in with `RiseIn`.
- Shadows are soft and tinted olive, for example `BoxShadow(color: Color(0x2428380A), blurRadius: 24, offset: Offset(0, 10))`.

## 3b. Tablets and foldables (approved by Anar 2026-12-22)

The app asks for the room it has, never for the device's name: `WindowSize.of(context)`. Folding, turning and split screen change it while the app runs, and the open page, the search words and a running timer stay.

| Size | When | Examples | Layout |
|---|---|---|---|
| `compact` | shorter side under 600 | phones, a foldable's outer screen | The phone design, unchanged |
| `medium` | usable width under 860 | Galaxy Z Fold and Pixel Fold open, upright iPad | Two even columns, tab bar at the bottom |
| `expanded` | usable width from 860 | iPad on its side, iPhone Duo open | Two panes, tab bar at the left |

- **Tab bar at the left:** the same glass circles, 16 px from the edge, in the middle of the height, Search 16 px below. Tapped, Search stretches into a 360 px field at the top of the page (33).
- **Crease:** the gap between two panes lies on it (`TwoPane`). Nothing to read or tap may cross it.
- **Discover:** the deck, and next to it "Bu bölmədən" with up to four more cards, together as tall as the deck. **Lists of recipes:** two columns from 560 px, three from 900 px.
- **Recipe:** `medium` keeps the sheet, with nutrition and buttons next to the ingredients. `expanded` has the photo at the left over the whole height, and the ingredients in two columns from 520 px.
- **How to make:** `expanded` has the photo with the timer at the left, and the step with a list of all steps at the right; a tap on a step goes to it. On a half-folded phone (Android) the timer is on the upright half and the step on the flat one.
- **Diary:** the week and the rings next to the meals and the plan.
- **Everything else:** one column in the middle, at most 640 px wide (`LightPage` does it, else `ContentWidth`). Sheets 560 px, the toast 420 px.
- **Phones stay upright** (`UprightPhone` on Android, `Info.plist` on iPhone). Tablets and open foldables turn.
- **A new page** is checked at 390 × 844, 673 × 841, 951 × 669 (with 84 px taken at the right) and 1180 × 820.

## 4. Motion system

**Rule:** every motion has a purpose. It shows where something went, what changed, or that the app is alive. Respect reduced motion: when `ReducedMotion.isOn(context)` is true, skip straight to the end state.

### Curves

| Name | CSS | Flutter | Used for |
|---|---|---|---|
| `smoothOut` | `cubic-bezier(.2,.8,.2,1)` | `Cubic(0.2, 0.8, 0.2, 1.0)` | The default: entrances, morphs, sheets, rings |
| `softSpring` | `cubic-bezier(.3,1.35,.5,1)` | `Cubic(0.3, 1.35, 0.5, 1.0)` | Slides after a tap or swipe: pills, tab circle, switch, a card let go. Goes 4% too far, once |
| `tapSpring` | `cubic-bezier(.3,2,.5,1)` | `Cubic(0.3, 2.0, 0.5, 1.0)` | Small size changes after a tap: released button, heart, badge. 25% too far, but of a 3% change |
| `morph` | `cubic-bezier(.6,0,.3,1)` | `Cubic(0.6, 0.0, 0.3, 1.0)` | The opening's shrinking: slow start, fast middle, soft stop. Measured from Anar's video |
| `settle` | `cubic-bezier(.5,0,.3,1.25)` | `Cubic(0.5, 0.0, 0.3, 1.25)` | Only the opening's logo: rises 3% too far and sits down |
| `fly` | `cubic-bezier(.5,0,.4,1)` | `Cubic(0.5, 0.0, 0.4, 1.0)` | Fly-to-basket arc |
| `easeInOut`, `easeOut`, `linear` | the same names | `Curves.easeInOut`, `Curves.easeOut`, `Curves.linear` | Loops, spinners and the timer ring |

Only `softSpring`, `tapSpring` and `settle` go past 1. The strong springs of v3 were removed in v4; don't bring them back, and don't use a spring on anything the user didn't just touch, except the opening's logo.

Entrances use our `RiseIn` (the wait is part of the animation, so it starts when the opening uncovers the screen). Besides that: built-in `Hero`, `AnimatedPositioned`, `TweenAnimationBuilder` and `ImageFiltered`.

### Animation catalog (v4)

| # | Screen | Animation | Duration / delay | Curve | Flutter approach |
|---|---|---|---|---|---|
| 1 | Every app start | **Opening:** the phone's own start screen is olive with the white logo in the middle, so the logo is there from the first moment. The app draws the same picture, holds it, then the olive and the logo shrink to the size of the small logo badge (the height ahead of the width and the corners round early, so it is a soft pill on the way, never a square), rise towards the side of the screen, go a little above the badge's place and sit down on it. **The olive stays until the photos of the first screen are loaded** (Anar, 2026-12-20: nobody should see a screen without photos). When they can't be loaded, or after 8 s, a line of white text and a white "Yenidən cəhd et" rise in at the bottom of the olive. The real badge is hidden until then. The page below starts its entrance when the olive has mostly left | hold 0.5 s (0.2 s after the first start), landing 0.95 s (size in the first 60%, rise from 25%) | size morph, rise settle | `OpeningSplash` above the router; size and centre move separately to the `NushBadge` it finds; `EntranceGate` holds the page's `RiseIn`s |
| 2 | Welcome | **Photo cross-fade:** the pages' photos fade into each other as the pages are swiped | follows the finger, or 0.45 s | smoothOut | `Opacity` from `PageController.page` |
| 3 | Welcome | **Entrance:** headline, feature lines and button rise one after another | 0.4 s, 0.1 s apart | smoothOut | `RiseIn` |
| 4 | Welcome | **Page dots:** the open page's dot is a longer pill | 0.3 s | smoothOut | `AnimatedContainer` |
| 5 | Welcome | **Button label:** "Növbəti" swaps to "Başla" on the last page | 0.35 s | smoothOut | `BlurSwap` |
| 6 | Search | **Filter pill select:** the tapped pill fills ink with white text, the old one turns white | 0.3 s | smoothOut | `AnimatedContainer` per pill |
| 7 | Home | **Photo cards come in:** each card fades in, rises 16 px and grows from 96%, one after another. Plays again when the category changes | 0.4 s, 0.1 s apart | smoothOut | `RiseIn`, and a new key per category so the cards are rebuilt. No `AnimatedSwitcher`: a dish in two categories would put the same Hero tag on screen twice |
| 9 | Discover | **Like:** when a recipe is saved, the heart grows to 1.15 and back | 0.45 s | smoothOut up, tapSpring back | `TweenSequence` |
| 10 | Recipe | **Fly to basket:** a saffron dot arcs from the button to the basket icon and fades into it, then the badge grows in | 0.6 s; badge 0.3 s at 0.6 s | fly; badge softSpring, then tapSpring | `Overlay` entry plus a quadratic Bézier path |
| 11 | Recipe | **Card opens into the recipe:** the card's photo grows into the full-width header while the page fades in (an iPhone's page slides, 53), and shrinks back to its place on the way back. Its corners stay round on the way. It never covers the sheet, also when the sheet is pulled up, and at the card it fades into the card's own photo; the sheet rises 40 px, then its blocks rise one after another | 0.5 s; sheet 0.4 s at 0.15 s; blocks 0.4 s from 0.3 s | smoothOut | `Hero(tag: 'photo-${recipe.id}')` with `FlyingPhoto`. The card keeps its photo during the flight (`placeholderBuilder`) |
| 13 | Recipe | **Calorie ring draw and macro bars fill** | ring 0.9 s at 0.4 s; bars 0.7 s from 0.45 s, 0.1 s apart | smoothOut | `TweenAnimationBuilder<double>` and `CustomPainter` arc |
| 14 | Recipe | **Number swap:** servings and amounts blur-swap up or down when +/− is tapped | 0.35 s | smoothOut | `AnimatedSwitcher` with fade, slide and blur |
| 15 | Recipe, Basket | **Check draw:** the circle fills and the check mark draws along its path | 0.35 s | smoothOut | `CustomPainter` using `PathMetric.extractPath` |
| 16 | Recipe | **Button morph:** "Add 6 to basket" becomes an outlined "In your basket · View", growing from 96% | 0.3 s | smoothOut | `BlurSwap` |
| 17 | Nutrition, Profile | **Sliding pill** | 0.4 s | softSpring | `AnimatedPositioned` |
| 18 | Nutrition | **Rolling kcal digits:** each digit rolls like a drum | 0.6 s, 40 ms apart | smoothOut | `DigitDrum` |
| 19 | Nutrition | **Concentric rings** animate to new values | 0.8 s, 0.1 s apart | smoothOut | `TweenAnimationBuilder` per ring |
| 20 | Nutrition | **Meal list swap:** rows rise in when the day changes | 0.4 s, 70 ms apart | smoothOut | `RiseIn` |
| 21 | Basket | **Strike draw (v3.1):** checking an item draws a 1.5 px line across its name from left to right (and erases it right to left), while the row fades to 50% | 0.4 s | smoothOut | `CustomPainter` or `AnimatedContainer` width under the text in a `Stack` |
| 22 | Basket | **Switch:** the thumb glides to the other side | 0.35 s | softSpring | `AnimatedAlign` |
| 24 | Basket | **Island toast:** a dark glass pill drops 14 px from the top, starts as a small capsule and opens to full width; icon and text sharpen in after it. Hides after about 3 s | 0.5 s | smoothOut | `ToastIsland` |
| 25 | Cook | **Story progress bar:** finished steps are full, and the current step fills with the timer | 0.6 s per change | smoothOut | `AnimatedFractionallySizedBox` |
| 26 | Cook | **Timer ring:** fills linearly every second and turns saffron when the time is up | 1 s linear | linear | `CustomPainter` with `Timer.periodic` |
| 27 | Cook | **Directional step swap:** text slides ±24 px from the side you navigate toward, out of a light blur; ingredient chips rise in after it | 0.4 s; chips 0.3 s, 60 ms apart | smoothOut | `BlurSwap`, `CookChip` |
| 28 | Cook | **Done:** the last step's button fades in, growing from 96% | 0.3 s | smoothOut | `DoneMorph` |
| 29 | All | **Press feedback:** buttons, chips, cards and tabs shrink to 0.97 (rows and big cards 0.98) while pressed, and spring back softly when let go | 0.15 s in, 0.3 s back | smoothOut in, tapSpring back | `Pressable` |
| 30 | All tabs | **Tab bar:** rises in from 16 px below the first time; the white circle slides from the open tab to the tapped one | 0.4 s; slide 0.4 s | smoothOut; slide softSpring | `RiseIn`; `TweenAnimationBuilder` |
| 33 | Tab bar | **Search morph:** the tab bar shrinks to a circle with the active icon while the Search circle stretches into a search field; contents cross-fade | 0.4 s width; 0.25 s fade at 0.15 s | smoothOut | One value drives both widths |
| 34 | Search | **Choice row reveal:** picking a filter slides in its row of choices (rise and fade); the picked one turns ink | 0.4 s | smoothOut | `AnimatedSize` plus `animateOnce` fade and slide; chip colors with `AnimatedContainer` |
| 35 | All photo cards and CTAs | **Arrow loop (v3.1):** on hover, focus or press, the ↗ arrow in the white knob flies out to the top right and comes back in from the bottom left | 0.55 s | smoothOut | Two `SlideTransition`s inside a `ClipOval` |
| 36 | New recipe (Phase 8) | **Morph button:** the white arrow knob stretches across the whole ink button (the label blurs out) and the arrow turns into a spinner; when the answer is there, the knob shrinks back and the island toast (24) appears. It was the Basket's order button until 2026-12-22; the code is in git at `bf09776` (`order_button.dart`) | 0.4 s stretch; spinner 0.8 s loop | smoothOut | `AnimatedContainer` width on the knob, `AnimatedOpacity` plus `ImageFiltered` blur on the label, `CircularProgressIndicator` |
| 37 | Basket | **Count roll (v3.1):** the "N məhsul" number in the title blur-swaps up or down when an item is checked | 0.35 s | smoothOut | Same widget as animation 14 |
| 38 | Recipe | **Pull-up sheet:** swiping the sheet up grows it over the photo until it sits 8 px under the round buttons; swiping down brings it back. The list scrolls only once the sheet is full. Let go, it keeps the finger's speed and stops softly on one of the two sizes (Anar, 2026-12-22: Flutter's own snap moves at one constant speed and felt slow on an iPhone) | 0.4 s settle, most of the way in 0.1 to 0.2 s | `ReleaseCurve` | `DraggableScrollableSheet`, with a `VelocityTracker` over the whole sheet |
| 39 | Discover | **Swipe deck:** the top card follows the finger and tilts up to about 13°, while a white stamp grows in (♥ "Sevimli" to the right, ✕ "Keç" to the left) and the cards behind move up. Past 28% of the width, or with a flick of 700 px/s, it flies off; otherwise it springs back softly. The buttons below play the same flight | `swipeAway` / `swipeBack` | smoothOut; back softSpring | Horizontal-drag `GestureDetector` driving an unbounded `AnimationController` |
| 40 | Discover | **Swipe nudge:** the first card leans 28 px right, then left, then rests, to show that it moves. Plays each time Discover opens, until the user has swiped 3 cards with a finger. Off with reduced motion | `swipeNudge` after `swipeNudgeDelay` | easeInOut | `TweenSequence` |
| 41 | Basket | **Own item:** something the user adds to the list rises in | 0.4 s | smoothOut | `RiseIn` |
| 42 | All light and ink sheets | **Sheet:** it slides up over the page and the tab bar | `orderSheetEnter` / `orderSheetExit` | smoothOut | `showLightSheet` |
| 43 | Profile (Phase 8) | **Follow morph:** the ink "İzlə" pill becomes the light glass "İzləyirsən ✓"; the follower count rolls | 0.3 s; count 0.35 s | smoothOut | `BlurSwap` (16) and `RollingNumber` (18) |
| 44 | Recipe (Phase 8) | **Cooked strip:** the photo tiles rise in, 0.1 s apart | 0.4 s each | smoothOut | `RiseIn` (41) with an `order` |
| 45 | New recipe (Phase 8) | **Publish and check:** "Dərc et" morphs into a spinner while the food check runs, then the island toast says the result | as 36 and 24 | smoothOut | Reuse the order button morph (36) and `AppToast` (24) |
| 46 | New recipe (Phase 8) | **Live nutrition:** the calorie ring and macro bars move to the new values each time an ingredient or amount changes | as 13 and 18 | smoothOut | `ProgressRing` and `RollingNumber` |
| 47 | All photos | **Photo arrives:** a dish photo from the server fades in over its stand-in. A full-size photo fades in over the card's smaller one. No movement | 0.3 s | smoothOut | `CatalogPhoto` |
| 48 | Dishes without a photo | **Stand-in:** the icons of the three main ingredients rise in one after another. Not again at every new try | 0.4 s, 0.1 s apart | smoothOut | `DishStandIn`, `RiseIn` |
| 49 | Opening, How to make | **Loading:** the logo's saffron dot becomes three, one after another, then starts again: nush. nush.. nush... The logo doesn't move, and the first new dot takes half a second, so a quick load shows none. It is the only loading sign with a loop. Animations off: three still dots | 1.6 s loop, 0.2 s out | smoothOut | `NushLoader` |
| 50 | Diary, Basket: every row that can be removed | **Swipe to remove:** the row follows the finger to the left and a 44 px tomato circle with a white bin grows in behind it. Let go past 30 px, or with a flick, and the row rests open 60 px wide; a tap on the circle removes it, a tap anywhere else closes it. Past half of the width it is removed at once. A removed row leaves to the left, then the rows below close the gap. No cross in the row; screen readers have it as an action | settle 0.35 s; leave 0.25 s, gap 0.25 s | settle softSpring; leave smoothOut | `SwipeToRemove` |
| 51 | Diary, Basket | **Remove hint:** the first row opens 60 px to the left, shows the red circle, rests a moment and goes back. Also on the pantry and plan lists. Plays until the user has swiped 3 times, and waits while the list is not visible. Off with reduced motion | 1.4 s after `swipeNudgeDelay` | easeInOut | `RemoveMotion` |
| 52 | How to make, the three share pages: every page with a cross | **Pull down to close** (Anar, 2026-12-22): the page slides up over the last one. A finger pulls it down again, and the last page shows above it. Let go past a quarter of the screen, or with a flick, it closes like the cross; otherwise it slides back | `cover` | a spring without a bounce, at the finger's speed | `CoverPage`, `PullDownToClose` |
| 53 | iPhone: every page above the tabs, Recipe detail too | **The iPhone's own page change** (Anar, 2026-12-22): the page slides in from the right, the one below moves a little to the left, and a swipe from the left edge goes back. Only a recipe's photo flies (11), and on the swipe it follows the finger (Anar, 2026-12-23). What is on the page comes in with it: `RiseIn` plays only for what appears later. Android fades | the system's 0.5 s | the system's | `stackedPage`, `CupertinoPage`, `PageArrival`, `ListHeroes` |

## 5. Screens and navigation

1. **Welcome** (four pages; Anar, 2026-12-20, and the fourth 2026-12-23; replaces `Main.dc.html`, which only had one slogan and a slider): the first start shows what Nush does. Each page is a full-screen dish photo with a two-line white headline at the top and three feature lines (a white icon in a 40 px dark glass circle and one sentence) at the bottom: **recipes, step-by-step cooking and own recipes**, **calories, the diary and the weekly plan**, **the shopping list, what is at home and sharing the list** (the third lines: Anar, 2026-12-23). The first three name only what everyone has; the fourth, **Nush Plus** (lula kebab photo), names what needs Plus: the week menu, calories from a plate photo, and an idea from a fridge photo. Below them the page dots and one full-width white button, 56 px tall: "Növbəti", and "Başla" on the last page. Swiping also turns the pages. The top has the logo badge and "Keç" (no language switch: the app follows the phone, Anar, 2026-12-24)
2. **Discover** (`Home.dc.html`; the sections were changed by Anar on 2026-12-24, so the HTML's chip row is out of date): one line with the open section's name and "Hamısına bax ›", and the recipes as a **swipe deck** (animations 39, 40). Under the deck, between ✕ and ♥, stands the **section button**: an ink pill, 56 px, with the section's round photo (44 px, 6 px gap), its name and ⌃. It opens the **section sheet** (a light sheet over the tab bar, "Nə bişirək?"): 60 px round tiles, four in a row, in three groups. *Sənin üçün*: Evdəkilərdən, Hədəfimə uyğun, Dostlardan. *Növ*: Kasalar, Fit, Səhər, Doyumlu, Fast food and Şirniyyat (the last two hidden while they have no recipe to offer). *Mətbəx*: every world kitchen while there are at most 8. With more (Anar, 2026-12-28), the 7 with the most recipes (the open one is always among them) and a *Hamısı* circle with a globe, which opens a second light sheet, "Bütün mətbəxlər": every kitchen by the alphabet in rows with a 44 px round photo, the name, how many recipes and a tick on the open one. The open one has a 2 px ring. A new section is one more tile, so Discover itself never gets longer. Each tile shows a photo of its first recipe, without repeating one. Fit is calculated from nutrition (at most 500 kcal and at least 15 g protein per serving). On a phone the card is 240 to 400 px, as tall as the page allows, so the button stays in thumb's reach. In the deck, right saves to favorites, left skips, and after the last recipe the first comes again. It shows that it can be swiped in three ways: up to two more cards peek out below (each 20 px lower, 6% smaller and 35% lighter), the first card nudges, and the ✕ and ♥ buttons stand on the side the card flies to. The buttons also serve people who can't swipe. On a saved recipe the heart is full, and tapping it removes the recipe
   - **Greeting** (Anar, 2026-12-20): a signed-in user sees "Salam, **Anar!**" across from the logo badge: Onest 20 px in ink, light and then bold, like the headline below it (`greetingLight`, `greetingBold`). The name is the first name from Google, or the `@name` for an account made with an email. Everyone else sees "Salam!". Signing in or out swaps it with `BlurSwap`
   - **Evdəkilərdən** (3.5a), the first section, shows what can be cooked with the pantry. Discover still opens on Kasalar. Its tile and button picture are the fridge from Profile, olive on a light olive circle, instead of a photo. The deck holds only the recipes that need nothing else (Anar, 2026-12-22). Basics (water, salt, sugar, black pepper, cooking oil) don't hide a recipe, but the card names a missing one: "Duz yoxdur"; the ones that miss 1 or 2 ingredients are on See all, under their own title. The small line under a card's title says "Hamısı evdədir" or "2 məhsul çatmır" in place of the kitchen, on See all too. With an empty pantry, or when nothing is ready, a short note and an ink button, "Evdə olanları seç", replace the deck, and "Hamısına bax" is hidden unless something is almost ready
   - **See all** and **Favorites** (`RecipeListPage`, above the tabs): back button (on every page above the tabs it stays at the top left, as blurred glass, while the page scrolls below it; no tab bar there), title, and the recipes as a column of photo cards. Every card in a list, also in Search, has a heart button at the bottom right, level with the numbers pill: a 34 px dark glass circle in a 48 px tap area, full saffron for a favorite and a white outline for the rest. On Favorites a removed card stays with an empty heart until the page is closed, so a mistake can be taken back
3. **Recipe detail** (`Recipe.dc.html`): servings stepper, macros, with "Only healthy dishes" on a small note when there is a lot of salt, saturated fat or sugar, and what to use less of (`HealthNote`), ingredients checklist, How to make, Add to basket
   - **Rəy bildir** (Anar, 2026-12-23): a light glass button under the ingredients of every recipe. It opens a light sheet with six chips (Bəyəndim, Miqdar səhvdir, Addım aydın deyil, Mətndə səhv var, Şəkil uyğun deyil, Başqa fikir), an optional note and an ink "Göndər", pale until a chip is picked. Then the island toast (24) says thanks. When sending fails the sheet stays open with the note in it. Nobody else in the app sees feedback
   - **Marks in words** (Anar, 2026-12-22): under the week, `DayResultNote` says how the picked day went ("Hədəfə çatmısan: 1.576 / 1.550 kkal"), or what the green and red marks mean when that day has none
   - **Playful note** (Anar, 2026-12-22): `FoodJokeCard` under the rings, today only, when a meal isn't healthy: a light glass row with a smiling line icon, the joke in `titleSmall` and the next step in caption. Calm like every card: no red, only `RiseIn`. Its texts are the only place in the app with an emoji (Anar's choice), at most one each
4. **Own meals** (`OwnMeal.dc.html`, 5.4, approved by Anar 2026-12-20): the Diary's Add opens a light sheet with "Reseptlərdən", "Öz yeməyim" and the saved own meals (+ logs one serving, a swipe hides one). The own meal page is a `LightPage`: name, a dark numbers card for one serving, the servings stepper, the ingredients (a tap changes the amount, a swipe removes) and the ink button. Search and amount are light sheets. An own meal never has a photo: `DishMesh` in its ingredients' colors with the heaviest one's icon. Every number from an approximate ingredient has ≈.
4. **Weekly planner** (`Planner.dc.html`, 5.5): ‹ dates › above the week strip (8 weeks back, 4 ahead); a day with a plan has a small dot. A coming day shows a dark `PlanCard` (planned kcal / goal with a bar) in place of the rings and only its plan; the Add pill says "Plana". Today lists its plan under the meals, each with an ink "✓ Yedim" pill. Recipe detail has "Plana əlavə et" next to "Gündəliyə yaz"; both open the light plan sheet with 14 day chips and 4 meal chips.
4. **For my goals** (`GoalsFit.dc.html`, 5.6): a section in *Sənin üçün*, a target icon on olive tint. Its deck holds only dishes whose serving fits the kcal left today, with "Bu gün qalıb: … kkal · … q protein" in caption under the title (`BlurSwap` when it changes). Under 150 kcal left, a short note replaces the deck.
4. **Nutrition diary** (`Nutrition.dc.html`): week strip, rings, meals. With own goals (5.2b) each day is tinted: olive light at 60% when the goal was reached, tomato at 18% when it wasn't, (a tap on a meal opens its recipe) with a 14 px circle on its top right corner, like the Basket's count (a check or a line, so color isn't the only sign); the strip keeps its height. The circle has a 1 px white ring and stays inside the strip, also on Sunday. On the ink pill the tint goes. Under the strip stands `GoalWeeksBadge` after the first full week: a small saffron pill with a cup and "1 həftə hədəfdə", also at the top right of Profile
5. **Basket** (`Basket.dc.html`): one shopping list, and at the bottom the bar that shares it. The HTML still shows the Wolt Market order card, which Anar took out on 2026-12-22: the app doesn't order for now
   - **From the plan** (Phase 6): while the coming plan needs things that aren't in the list, a light glass card with the list's radius sits above it: calendar icon, "Planındakı yeməklər üçün", "N yemək · M məhsul lazımdır" and a small ink "Səbətə at". It disappears once everything is added.
   - **The list** (3.5b, replaces the groups by recipe in the HTML): one light glass card with every ingredient once, in the order the recipes need them. Left: the tick, the name (14 px) and under it the dishes it is for (12 px, muted). Right, aligned to the end: what to buy in a stronger 13 px ("≈ 1 paket · 800 q"), and under it what is needed (12 px, muted, "480 q lazımdır"), left out when it is the same. Pack sizes and weights made from pieces are estimates, so they start with ≈, and a 12 px line under the title says so. When we don't know how something is sold, only the needed amount is there. Rows never change places. A swipe to the left removes one, like an own item (animation 50); the ingredient then leaves every recipe in the basket
   - **Clear** (Anar, 2026-12-23): a glass bin at the right of the title, shown while the list has anything. An ink sheet asks first; it removes the recipes' things and the own items, and leaves the pantry
   - The card's top line has the title "Alınacaqlar" and the hint "Aldıqlarına toxun". After a tick the hint turns into the small glass pill from Recipe detail, "İndi evdədir · 1", which puts what was bought into the pantry and shows the island toast (24). Pill r 18, gap 18, card radius 36
   - **Share bar** (Anar, 2026-12-22; replaces the Wolt order bar and the share circle in the header): above the tab bar, 12 px from the sides, an ink button, 56 px, with WhatsApp's logo and "WhatsApp-da paylaş", then a gap of 8 and a 56 px glass circle with the share icon for every other app. WhatsApp opens with the list written out, and the user picks whom to send it to; without WhatsApp on the phone the share sheet opens. The logo has the button's text color, not WhatsApp's green, so it fits both modes. The bar is hidden when nothing is left to buy
   - **Own items** (3.5c): the first row, under the line about estimates, is a text field, an olive + in the column of the ticks and the hint "Məsələn: 2 çörək". It is at the top so the keyboard never covers it. A ✓ at the end adds what was typed, and the keyboard stays open for the next one. Own items stand under it, newest first: tick, name, the amount if one was typed (stronger 13 px, like what to buy), and a swipe to the left removes them. An empty basket shows the card with only this row, and "Səbətin hələ boşdur." under it
   - **The shared text** (3.5c): what is still to buy: 🛒 and the title, the dishes, one ▫️ line per thing with its amount, a short note about ≈, and `nush.` at the end
6. **How to make** (`Cook.dc.html`): step-by-step cooking mode with timers
   - The saffron dot that pulses while the timer runs is 8 px and sits before the word "Bişir", like a "live" sign. In the HTML it floats next to the ring, where Anar couldn't tell what it meant (2026-12-20)
   - **Lock screen:** the phone's own notification card with the `n.` icon in olive, the step as title, the dish under it and the time counting down. When the time is up it turns into "Vaxt bitdi: …" and rings. The first timer explains the exact alarm permission in an ink sheet (radius 36 on top) with a white "İcazə ver" and a quiet "İndi yox"
7. **Profile** (no HTML, built in 3.2): the title; one line with the word "Dil" and a small AZ / RU / EN switch (a 36 px glass capsule with a sliding ink pill 3 px inside it, animation 17; each language has a 48 px tap area); and a small muted "Foto müəllifləri" link at the bottom, above the tab bar. Settings and legal links stay quiet: the middle has the favorites row (a heart, "Sevimlilər", the number of recipes, ›) and the pantry row (a fridge, "Evdə olanlar", the number of ingredients, ›), then the daily goals row (a flag, "Gündəlik hədəflər", the calorie goal, ›), and the switch "Yalnız sağlam yeməklər" (a leaf)
   - **Signed in** (Anar, 2026-12-20): no title and no account row. The top is the user, in the middle: an 88 px round photo from Google (or the first letter of the name on olive tint), the full name in h1 and the `@name` under it, then the week badge. A glass gear button at the top right opens the account page, which has the same top with the email, and logging out and deleting
   - **Account row** (4.4), only without an account or while a name or password is missing, the first of the rows: a person icon, "Hesab", and at the right "Daxil ol", "Ad seç" or the `@name`, ›
   - **Account pages** (above the tabs; no HTML): back button, title, one line of text, 52 px glass pill fields and one 56 px ink button with the label in the middle; while it works, a small spinner replaces the label (16). The quieter way is a glass button of the same size, quiet links are plain bold text. A problem is one line above the button that rises in: a tomato icon and ink text. Google and Apple stand above the email field, as glass buttons with their own logos
   - **Deleting** asks in the ink sheet (like the exact alarm one), with a white "Hesabı sil" and a quiet "Ləğv et"
8. **At home** (Anar, 2026-12-23; replaces the page of all chips): the Basket tab has a glass capsule "Alınacaqlar | Evdə" with a sliding ink pill (17), hidden while the keyboard is open. Profile → Evdə olanlar opens the same list above the tabs. Only what is at home is listed, under Soyuducu, Dondurucu and Rəf, each a glass card: icon, name, "3 gün əvvəl", and a level pill (olive tint "Var", saffron "Az qalıb"; a tap changes it, no amounts). A swipe removes (50); a tap on the row moves it to another place. When cold food is as old as its storage time, a "Tez işlət" card with "Nə bişirim?" stands on top and that row's line is tomato. "Əlavə et" (the wide ink button) opens a tall light sheet over the tab bar: search, the fridge photo, the usual things as chips. After the last cooking step a light sheet asks "Nəsə qurtardı?": a tap on a chip goes Az qalıb, Bitdi, back.
   - **On Recipe detail** the pantry's ingredients start ticked. After a new tick, the hint next to "İnqrediyentlər" turns into a small glass pill, "Yadda saxla · 1" (36 px in a 48 px tap area), which puts the new ticks into the pantry and shows the island toast (24). The rows don't move
9. **Search** (from the tab bar, over any tab; no HTML, built in 3.7): the Search circle turns into the field (33) and the page fades in over the tab, on the same mesh gradient. The tab bar stays, with the field above the keyboard
   - **Filters:** one row of 44 px glass pills that scrolls sideways: Kateqoriya, Mətbəx, Kalori, Pəhriz, each with an 18 px ⌄. A tap opens its choices as a second row of 34 px pills (34) and turns the arrow. A pill with something picked is ink and says what ("Türkiyə"). Tapping a picked choice removes it. Only one filter is open at a time
   - **Results:** "10 resept" and, when something is picked, "Filtrləri sil" at the right; then the photo cards from See all. With nothing typed or picked, every recipe is there. With no match, only "Uyğun resept tapılmadı." Scrolling puts the keyboard away; ✕, the tab's circle and Android's Back close search and forget it
10. **Photo credits** (from Profile, above the tabs): back button, title, a line about the source, and one glass card per photo: a 72 px photo (radius 14), the dish, the author, the photo's own title, and two white ↗ pills for the original and the license
11. **Daily goals** (with a switch for goal notifications under the rows when the goals are the user's own; from Profile, above the tabs; no HTML, built in 5.2): back button, title, one line, the ink button "Mənə uyğun hesabla", and a glass row for calories, protein, carbs, fat and fiber, each with the − number + stepper from Recipe detail (14). The row's ends run parallel to the stepper's. "Standart hədəflərə qayıt" shows only when the goals aren't standard
12. **Your goals** (no HTML, built in 5.2): the questions about the body. It opens once after Welcome, without a Back button and with "İndi yox", and later from Daily goals. Sex as two choices side by side; age, height and weight as glass rows with a number field; five answers about sport (none, 1–2, 3–4, 5–7 times a week, hard work) and three aims as full-width choices with one line of explanation. A picked choice turns ink (6). Sex and activity start empty. When everything is answered, a glass card shows the day's calories and the other goals, and changes with each answer (16). Problems are named only after the first tap on "Hədəflərimi qur". A small note at the bottom names the formula and says it isn't medical advice

The bottom nav is the glass tab bar from §1c: 4 icon-only tabs in a frosted glass pill, plus Search as a separate round glass button that turns into a search field. It replaced the dark label pill on 2026-12-18.

## 6. Using this with Claude Code

1. This file lives at `docs/DESIGN.md`; the screens live in `design/screens/`.
2. The CLAUDE.md in this package already tells Claude Code to follow this file.
3. Build one screen at a time, starting with the theme. For example: "Read docs/DESIGN.md and create lib/core/theme/app_theme.dart with the colors, text styles and curves." Then: "Build the Welcome screen from design/screens/Main.dc.html with animations 1–5."
4. To see a screen while you build, open the canvas link at the top of this file and press Play.
5. The HTML shows real seed numbers at today's seed values. If `docs/SEED_FIXES.md` has been applied, the app's numbers will differ from the HTML: the seed wins.

## 7. Story cards for Instagram (2026-12-18)

Anar's idea: like Spotify or Netflix, people share what they cooked to Instagram Stories, and the card shows it came from Nush. Design canvas: https://claude.ai/artifact/38euUc7Q7cp6Bku6VpHZ2M. HTML references: `design/screens/StoryCooked.dc.html`, `StoryCookedSticker.dc.html`, `StoryRecipeLink.dc.html`, `StoryFitDay.dc.html` and `ShareSheet.dc.html`. Roadmap tasks 3.9 to 3.11 and Recipe links, all in Phase 6.

- **Size:** a card is drawn at 360 × 640 and saved at 1080 × 1920 (×3). Keep text and logos out of the top 80 px and the bottom 110 px, where Instagram draws its own buttons and the reply field.
- **Brand mark:** the `nush` wordmark (Onest 800, ink or white) with a 6 px saffron dot after it, on every card, as in the logo (§1f). From Phase 8, a card made from a user's recipe also shows the author's `@name` (13 px, 600) before the wordmark, so the author is credited and Nush is seen.
- **Three cards, one language (§0):**
  - *Bişirdim* (cooked): the real recipe photo full screen, dark shade at top and bottom, a dark-glass pill `nush | Bişirdim` at the top, then the date line, a two-weight headline (kitchen 400 / dish 800, white) and a dark-glass stat pill (time, kcal per serving, protein). Variant: the user's own photo as background, and only a small dark-glass card (photo, `Bişirdim`, dish, stats, wordmark), tilted −3°, sent to Instagram as a sticker.
  - *Bunu sınamalısan* (try this): the light mesh background, a two-weight headline, a white card (radius 30) with the photo, a dark-glass nutrition pill on it, the kitchen line, the dish and up to three ingredient chips plus an ink `+N` chip. Under it, "Resepti Nush-da aç" and an empty place for Instagram's link sticker.
  - *Bugünkü nəticə* (today): ink background with faint oliveLight and saffron glows, the date and wordmark, `Bu gün` 400 / `70 q` 800 in oliveLight / `zülal`, a dark-glass card with the calorie ring (saffron) and protein ring (oliveLight), and the day's meals as round photos (62 px, 2 px white ring) with slot and protein. With "Show calories" off, the calorie ring and numbers are left out.
- **Share sheet:** opens over the finished How to make screen (and from Recipe detail and the Diary ring card, with that card picked). Light mesh sheet, radius 36 on top; three card previews to pick from (selected: 3 px ink ring); a glass group with "Öz şəklimi çək" and the "Kalorini göstər" switch; the ink main button "Instagram Story" with the white arrow knob; two light-glass buttons "Başqa tətbiq" and "Şəkli saxla".
- **As built (3.9):** with one card there is no row of cards yet: the sheet shows it as one larger preview. The pills don't blur, so the saved picture is the same on every phone. A long dish name gets smaller letters (46, 38, 32 or 28), at most 3 lines.
- **As built (3.10, 3.11):** each place shares its own card, so there is still no row of cards: Done in How to make gives *Bişirdim*, the ring card *Bugünkü nəticə*, Recipe detail *Bunu sınamalısan*. "Kalorini göstər" is a row under the preview, only for the day's card. A past day says "Günün nəticəsi" instead of "Bu gün", and a day with more than three meals shows the three with the most protein. On the recipe card the ingredient chips keep to one line, so long names show fewer of them and a larger `+N`.
- **Numbers are real:** the same rule as everywhere: kcal and protein come from the seed through `NutritionCalculator` and `DiaryCalculator`, never typed into a card.

## 8. Community (Phase 8, planned 2026-12-19)

Anar's idea: people share their own recipes, follow friends and show what they cooked. Everything follows §0: the mesh gradient, light glass cards, real photos, ink main buttons. There are no HTML references yet: each screen below gets one before its task starts.

**Rules for user content on screen**
- A user's photo is real food, checked before others see it (ROADMAP Phase 8). A recipe without a photo can stay private and shows the color fallback (§1d), but it can't be shared with others.
- Numbers on a user's recipe are calculated from its ingredients like ours, never typed.
- The author is always visible: a 28 px round photo and `@name` (13 px, 600) under the title, and "Remiks: @leyla" after it when it is a remix.
- User text is shown in the language it was written in, in every app language.

**Built (private part, 2026-12-22):** `design/screens/OwnRecipe.dc.html` is the approved design for "Reseptlərim", the form and the step sheet, and wins over points 1 to 7 below. Different from them: the numbers stand on the dark `NumbersCard` of own meals, and a step is written in a sheet with its timer. Back keeps an unfinished recipe as a draft (white "Qaralama" pill on its card), so there is no draft button; a finished recipe with changes asks first (`AskSheet`, ink). Without point 8 yet: everything is private, which a lock line under the title says.

**Built (profile and follow, 2026-12-23):** the canvas https://claude.ai/code/artifact/15a2b40b-bb19-471e-99a0-44efaf7c30ce has `AuthorProfile` and `Friends`. Different from the text below for now: the third number is "İzləyir" until cooking is counted, there are no badges, the recipes use the normal photo cards (`RecipeCardColumn`), ⋯ has only Blokla, and the Dostlardan chip has an icon like the pantry's. "Kim görür" is two pills, Yalnız mən and İzləyicilər, and shows only to a user with a `@name`. The user's own photo has a small ink camera on its edge (`AvatarButton`), on Profile, on the account page and on their public profile.

**Built (reports, 2026-12-23):** the report sheet below, with solid white rows like the sheets' other rows. It opens from ⋯ on a profile (three reasons, without "Yemək deyil") and from "Şikayət et" under a friend's ingredients, where our recipes have "Rəy bildir"; the ⋯ circle on Recipe detail came with remixes. A hidden recipe says why in the place of the kitchen on its card, and in the form under "Kim görür".

**Built (remix, 2026-12-23):** ⋯ replaces the share circle on Recipe detail and opens a sheet of rows: Remiks et, Resepti paylaş (our recipes), Şikayət et (a friend's; it is no longer under the ingredients). The form is titled "Sənin remiksin". "Remiks: @leyla" stands under the title there and on Recipe detail, where a tap opens the author or our recipe. The user's own recipes keep the pencil.

**New recipe** (Profile → "Reseptlərim" → +, or "Remiks et"; a light page above the tabs). One scrolling column of glass cards, each with a section title:
1. **Photo:** a 4:3 glass drop area (radius 30) with a camera icon and "Şəkil əlavə et" (camera or gallery). After picking, the photo fills it with a dark glass "Dəyiş" pill at the bottom left.
2. **Name:** a 52 px glass text field.
3. **Kitchen and category:** the 34 px choice pills from Search (§5.9).
4. **Time and servings:** two steppers like the servings stepper on Recipe detail.
5. **Ingredients:** rows like Recipe detail's (36 px icon tile, name, then an amount field and a unit pill at the end; row radius 23). "+ İnqrediyent" opens the ingredient search from My pantry (§5.8) as a sheet. Under it a quiet "Siyahıda yoxdur?" link sends a request; there is no free-text ingredient.
6. **Nutrition:** a white card with the calorie ring and macro bars from Recipe detail, titled "1 porsiya", moving live (46).
7. **Steps:** numbered glass rows (number in a 30 px ink circle), a text field, an optional "⏱ 10 dəq" pill, and a drag handle to reorder. "+ Addım" at the end.
8. **Who sees it:** a sliding pill selector (17): Yalnız mən · Ailə · İzləyicilər · Hamı. For a new account "Hamı" is muted with one 12 px line under it: "3 resept dərc edəndən sonra açılır".
- Bottom: the ink "Dərc et" button with the white arrow knob, and a light glass "Qaralama kimi saxla". Missing fields are named in a 12 px tomato line under the field, only after the first try to publish.
- **While checking** (45): the button turns into a spinner, "Yoxlanılır…". A rejected recipe keeps a small dark glass pill "Dərc olunmadı" on its card in "Reseptlərim" with a "Niyə?" link that shows the reason and "Şəkli dəyiş".

**Author profile** (`/u/:handle`, above the tabs; the own Profile tab gets the same header above its rows):
- An 88 px round photo with a 3 px white ring, the name (Onest 28, 800), `@name` (muted) and up to two lines of bio.
- One glass row with three numbers: Resept · İzləyici · Bişirilib.
- An ink "İzlə" pill that becomes light glass "İzləyirsən ✓" (43). A 46 px glass ⋯ circle opens Şikayət et and Blokla.
- Badges: a row of 34 px glass circles with line icons, the name under each in 11 px.
- Recipes: a two-column grid of small photo cards (radius 24, 200 px tall, title in white at the top left, the dark glass kcal pill at the bottom left).

**Dostlardan on Discover:** a category chip after Evdəkilərdən, with three overlapping 22 px round profile photos instead of a dish photo. The deck holds friends' recipes and cooked photos, and the line under a card's title says "@ali · 2 saat əvvəl" in place of the kitchen. Without anyone followed: "Hələ heç kimi izləmirsən" and an ink "Dost tap" button (invite link and people search). Search shows a row of people above the recipes when the words match a name.

**On Recipe detail** (a user's recipe or ours):
- **Bişirənlər:** after the ingredients, a sideways row of 72 px rounded photos (radius 18) of cooked posts, rising in (44). The title line says "14 nəfər bişirib ›" and opens them all.
- The ⋯ circle at the top has Remiks et, Paylaş and Şikayət et.

**Report sheet:** a light mesh bottom sheet (radius 36): "Nə problemdir?", four glass rows with a radio circle (Yemək deyil, Təhqiredici, Spam və ya reklam, Oğurlanmış şəkil), an optional note, and an ink "Göndər". The island toast says "Təşəkkürlər, baxacağıq" and the post disappears for the reporter at once.

**Built ("I cooked it too", 2026-12-23):** the strip stands under the ingredients, before the buttons. "Mən də bişirdim" is a full-width light glass pill under the photos, like "Rəy bildir", so either thumb reaches it (Anar, 2026-12-23), and is there only while the user has no photo yet; the title is "Bunu bişirmisən?" while nobody cooked it. It and every photo open `/recipe/:id/cooks`: one glass card per photo with who cooked it, a flag to report it, or a ⋯ menu on one's own (change, remove). Before a photo is shared, a sheet shows it and says who sees it. After How to make the button is light glass under "Instagram Story". A profile's third number is "Bişirilib" in place of "İzləyir".

**Dish of the week (built 2026-12-23):** a slim glass card on Discover under the chips, at least 62 px tall, radius 31: a 44 px saffron circle with a flame icon, "Bu həftə: Qutab", under it "14 nəfər bişirib" or "İlk sən bişir", and ›. It opens the recipe.

**Badges (built 2026-12-23):** on a profile, above the recipes: 34 px glass circles with line icons and the name under each. Only earned ones show.

**Profile rows** (Phase 8 adds them to the middle): Reseptlərim, Ailə (members as round photos, an invite link button, the family's recipes) and "Dostunu dəvət et" (the share sheet with the invite link).

**Built (family, 2026-12-23), no canvas yet:** Profile → Ailə opens a light page above the tabs. Without a family: two-weight title "Ailənin / reseptləri", one line on what it is for, a name field with the ink "Ailə qur", and "Səni dəvət ediblər?" with a code field and "Qoşul". With one: "Ailəmiz / <name>", members as 60 px round photos (the owner is marked "Qurucu"), the ink "Ailəni dəvət et" for the owner with a line that the code works 7 days, then the family's recipes as photo cards. The leave button is the round one at the top right. "Kim görür" is Yalnız mən · Ailə · İzləyicilər; picking Ailə without a family opens this page.

**Recipe web page** (`nush-app-cag.pages.dev/r/…`, plain HTML on Cloudflare Pages): the same look in a browser: mesh background, the photo card, title, author, the kcal pill, ingredients and steps, and a sticky ink "Tətbiqdə aç" button with the App Store badge. The photo is the link preview image (Open Graph). The language follows the browser, Azerbaijani by default.

## 9. Nush Plus (Phase 9)

Plus never makes the free app feel smaller: no locks on free things and no popups at start.

- **Plus mark:** a small pill "Plus" (Onest 700, 12 px, ink with white text and a 4 px saffron dot, like the logo). It sits next to Plus features instead of a lock icon. No gold and no gradient fills.
- **Profile:** a white card at the top of the rows: "Nush Plus", one line ("Şəkildən kalori, həftəlik menyu və daha çox") and an ink "7 gün pulsuz" pill. For a Plus user it says until when and links to managing the subscription.
- **Paywall sheet** (opens only from a tap on a Plus feature or the Profile card): light mesh sheet, radius 36 on top.
  - A 200 px real dish photo at the top with a shade, and the white two-weight headline `Nush` 400 / `Plus` 800.
  - Four benefit rows (36 px icon tile, title, one muted line): Şəkildən kalori · Evdəkilərdən AI təklif · Həftəlik menyu və səbət · Ətraflı hesabatlar.
  - Two glass plan cards side by side, the picked one with a 3 px ink ring: "Aylıq" and "İllik" with a small saffron "−N%" pill. Under them a quiet "Founder · ömürlük" row while it is offered.
  - The ink button "7 gün pulsuz başla" with the arrow knob, and under it in 12 px muted: the price after the trial and "İstənilən vaxt ləğv et". Then three small links: Bərpa et · Şərtlər · Məxfilik.
  - **Prices are never typed:** they come from the App Store through RevenueCat, in the user's currency, like the real-numbers rule for nutrition.
  - "Kodun var?" opens Apple's offer code sheet (creator codes).

## 10. AI (Phase 10, Plus)

Design: `design/screens/AiPhoto.dc.html` (2026-12-22). Every way in shows the Plus mark (`PlusMark`, §9) and is there only while its switch is on.

- **Plate photo, start:** the Diary's Add sheet gets a third choice, "Şəkil çək", not while planning a coming day. A short `LightPage` says how to take the photo and where it goes, then the button opens the phone's own camera (no camera package: it would add size, and the page explains the frame).
- **While it looks:** the photo stays at the top, with the logo's dots (`NushLoader`) and one line under it.
- **The result (Anar, 2026-12-28):** the own meal page opens filled in, with the title "Şəkildən / tapdıqlarım", the photo, the total grams and each ingredient with its grams and kcal. Grams are changed, rows swapped, removed or added as in any own meal. Hidden cooking oil is a row of its own.
- **Result page (Anar, 2026-12-28):** the photo across the top, a sheet over it with the name and total grams, the calories on a dark card, three macro cards, our serving in a dashed box, no explaining line; chosen, it gets a solid olive line, a tint and a tick (chosen: our amounts, and our ingredients that are missing are added; our cooking fat replaces another one, so no fat is counted twice; other ingredients stay; tap again: back). Swapping an oil or fat lists the other fats first, the fix button, the ingredients, and the main button that stays at the bottom. No title, warning line or servings stepper.
- **Similar foods (Anar, 2026-12-28):** with our serving chosen, a food that only the photo saw beside a similar one from our recipe (`SimilarIngredients`) gives both rows a saffron outline and a line "… ilə oxşar". Nothing is removed for the user.
- **Fix result (Anar, 2026-12-28):** an olive-tint pill opens a light sheet with a few lines to write what is wrong and one button. The answer replaces the list.
- **Our dish found:** the page takes our recipe's name and offers our serving in the dashed box. Logged unchanged, it counts as that recipe.
- **Honest numbers:** a meal from a photo keeps ≈ on its page and in the Diary (`OwnMeal.isEstimate`), with no separate warning line, because ≈ says it (Anar, 2026-12-28). Our own serving, unchanged, is logged without ≈.
- **Fridge photo:** a row on My pantry. What was found comes as ticked chips (`AtHomeChip`); a tap takes one out, and the button adds the rest.
- **Today's dishes ("Bu gün sənə uyğun", no AI):** a row under the "Evdəkilərdən" deck. The page shows three of our own recipes as photo cards, picked by rules (calories left today, food to use soon, what is at home, nothing eaten in the last 3 days, allergies). One set a day is free; Plus has a quiet button for three others. When none suits, a sentence and the main button "Bu yeməyi istəyirəm".
- **No answer:** the page says why (limit, busy, no food, no internet) and offers trying again where that helps, or adding the meal by hand. Nothing else stops working.
