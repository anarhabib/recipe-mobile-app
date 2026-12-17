# Mise: design spec for Flutter

The source of truth is the design canvas: https://claude.ai/artifact/3fxSCf2mJEFb5w4gNyqUtM
The HTML source of every screen is in `design/screens/` (from the project root). These files are a reference for layout and motion. They are not Flutter code. Use them to read exact sizes, colors and copy.

Phone frame: 390 × 844 logical px, which maps 1:1 to Flutter logical pixels. There is no fake status bar: content starts 58 px from the top, so use `SafeArea` plus about 12 px of padding.

## 1. Colors

| Token | Hex | Used for |
|---|---|---|
| `background` | `#EEF1E4` | App background (light sage) |
| `surface` | `#FBFCF7` | Cards, inputs, light buttons |
| `ink` | `#18200C` | Main text, dark buttons, nav bar, Cook mode background |
| `muted` | `#5C6650` | Secondary text (passes 4.5:1 on background) |
| `olive` | `#4E6A0F` | Primary brand color, hero card, primary buttons |
| `oliveLight` | `#C9D77A` | Selected pills, active nav item, rings |
| `oliveTint` | `#DCE6C2` | Big background blob on Welcome |
| `track` | `#E4E9D6` | Progress tracks, dividers |
| `saffron` | `#F0A830` | Accent: + button, timer, order button, badges |
| `tomato` | `#D9481C` | Accent: notification dot, fat bar, logo dot |
| `darkSurface` | `#2C3620` | Chips and buttons on dark screens |
| `darkTrack` | `#3A4628` | Tracks on dark screens |

Food illustration colors: rice `#F4EBD3`, greens `#5E8A22`, tomato `#E2502A`, avocado `#C9D77A`, carrot `#F29A38`, lamb `#8A4B2A`.

Do not use gradients, emoji or colored left-border cards.

```dart
class AppColors {
  static const background = Color(0xFFEEF1E4);
  static const surface = Color(0xFFFBFCF7);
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

## 2. Typography

Both fonts are bundled in `assets/fonts/`. Don't load them with the `google_fonts` package: the Onest files it downloads have no ə.

- **Display:** Onest, weights 700 and 800, with tight letter spacing. The HTML screens still show Bricolage Grotesque, which has no ə and no Russian letters. Onest is about 4% wider.
- **Body:** Inter, weights 400, 500 and 600.

| Style | Font | Size / line height | Weight | Letter spacing |
|---|---|---|---|---|
| hero (Welcome headline) | Onest | 44 / 1.02 | 800 | -1.8 |
| h1 (screen title) | Onest | 28–32 / 1.05 | 800 | -1 |
| cardTitle | Onest | 26 / 1.05 | 700 | -0.5 |
| h2 (section) | Onest | 18 | 700 | 0 |
| timer | Onest | 58 / 1 | 800 | -2, tabular figures |
| body | Inter | 15 / 1.5 | 400 | 0 |
| label | Inter | 14 | 500–600 | 0 |
| caption | Inter | 12–13 | 400–500 | 0 |

The copy in the HTML is English. Azerbaijani and Russian texts are often longer, so let text wrap and never give a text box a fixed width.

## 3. Spacing, radius, sizes

- Screen side padding is 20 px (24 px on Welcome and Cook). Gaps come from the scale 6, 8, 10, 12, 14, 16, 18, 22.
- Radius: chips and pill buttons 999 (stadium), big cards 32, list cards 18–26, bottom sheets 36 (top corners only), icon tiles 12–14.
- Touch targets are at least 44 px. Round icon buttons are 46 px, the main CTA is 56 px tall, and nav items are 48 px.
- Shadows are soft and tinted olive, for example `BoxShadow(color: Color(0x2428380A), blurRadius: 24, offset: Offset(0, 10))`.

## 4. Motion system

**Rule:** every motion has a purpose. It shows where something went, what changed, or that the app is alive. Respect reduced motion: when `ReducedMotion.isOn(context)` is true, skip straight to the end state.

### Curves

| Name | CSS | Flutter | Used for |
|---|---|---|---|
| `smoothOut` | `cubic-bezier(.2,.8,.2,1)` | `Cubic(0.2, 0.8, 0.2, 1.0)` | Entrances, sheets, fills |
| `spring` | `cubic-bezier(.34,1.56,.64,1)` | `Cubic(0.34, 1.56, 0.64, 1.0)` | Sliding pills, badges, button morphs |
| `softSpring` | `cubic-bezier(.34,1.3,.64,1)` | `Cubic(0.34, 1.3, 0.64, 1.0)` | Rings, rolling numbers, bars |
| `fly` | `cubic-bezier(.5,0,.4,1)` | `Cubic(0.5, 0.0, 0.4, 1.0)` | Fly-to-basket arc |
| `dramatic` | `cubic-bezier(.7,0,.2,1)` | `Cubic(0.7, 0.0, 0.2, 1.0)` | Splash morph |
| `plateDrop` | `cubic-bezier(.2,.9,.25,1.15)` | `Cubic(0.2, 0.9, 0.25, 1.15)` | Plate drop-in (2) |
| `switchBounce` | `cubic-bezier(.3,.7,.4,1)` | `Cubic(0.3, 0.7, 0.4, 1.0)` | Switch double bounce (22) |
| `easeInOut`, `easeOut`, `linear` | the same names | `Curves.easeInOut`, `Curves.easeOut`, `Curves.linear` | Loops, pulse rings, spins and the timer ring |

Suggested packages are `flutter_animate` for entrances and staggers, plus built-in `Hero`, `AnimatedPositioned`, `TweenAnimationBuilder` and `ImageFiltered`.

### Animation catalog

| # | Screen | Animation | Duration / delay | Curve | Flutter approach |
|---|---|---|---|---|---|
| 1 | Welcome | **Splash morph:** a full olive screen shrinks to a 92 px rounded logo tile, holds, then fades and scales to 0.4 | 1.6 s total (0–30% hold, 30–62% shrink, 80–100% fade) | dramatic | `ClipRRect` with an animated rect and radius in an `AnimationController` |
| 2 | Welcome | **Plate drop-in:** scale 0.6 to 1 and rotate -40° to 0°, then a slow endless spin | 1.1 s at 1.2 s delay, spin 48 s per turn | spring-ish `Cubic(0.2,0.9,0.25,1.15)` | `RotationTransition` and `ScaleTransition` |
| 3 | Welcome | **Blur text reveal:** each headline line rises 28 px out of an 8 px blur | 0.8 s, staggered 1.45 / 1.6 / 1.75 s | smoothOut | `flutter_animate`: `.fadeIn().moveY(begin: 28).blur(begin: Offset(8,8))` |
| 4 | Welcome | **Floating tags:** rise in, then bob ±12 px forever | 0.7 s, then a 5 s loop | ease-in-out | `.animate(onPlay: (c) => c.repeat(reverse: true)).moveY()` |
| 5 | Welcome | **CTA pulse ring** on the arrow knob and **chevron shimmer** (››› fading in sequence) | 1.8 s / 1.4 s loops | ease-out | `AnimatedBuilder` drawing the ring with a fading `BoxShadow` |
| 6 | Home | **Sliding kitchen pill:** the highlight moves under the tapped kitchen | 0.55 s | spring | `AnimatedPositioned` inside a `Stack` |
| 7 | Home | **Card swap:** the recipe card enters from +60 px x and +4° rotation; the back card follows 80 ms later | 0.6 s / 0.7 s | smoothOut | `AnimatedSwitcher` with a custom transition and `ValueKey(kitchenId)` |
| 8 | Home | **3D tilt:** the card stack tilts up to ±7° toward the finger and springs back on release | 0.35 s | smoothOut | `Transform` with `Matrix4.identity()..setEntry(3,2,0.001)..rotateX()..rotateY()` from `onPanUpdate` |
| 9 | Home | **Like burst:** the heart scales to 1.4, and 6 dots shoot 30 px outward and fade | 0.45 s / 0.6 s | spring / smoothOut | Scale tween plus 6 `Transform.translate` dots rotated 60° apart |
| 10 | Home, Recipe | **Fly to basket:** a saffron dot arcs from the + button to the basket icon, then the badge pops in | 0.8 s; badge 0.5 s at 0.6 s | fly; badge spring | `Overlay` entry plus a quadratic Bézier path; badge `ScaleTransition` |
| 11 | Recipe | **Hero entrance:** the plate spins in from -120° at 0.5 scale; the sheet slides up 120 px | 1.1 s; sheet 0.8 s at 0.2 s | spring / smoothOut | Use `Hero` for the plate from the Home card in the real app |
| 12 | Recipe | **Steam wisps:** three bars rise and fade in a loop | 3 s loop, staggered 1 s | ease-in-out | `flutter_animate` loop |
| 13 | Recipe | **Calorie ring draw and macro bars fill** | ring 1.4 s at 0.8 s; bars 1 s at 0.9 / 1 / 1.1 s | smoothOut | `TweenAnimationBuilder<double>` and `CustomPainter` arc |
| 14 | Recipe | **Number swap:** servings and amounts blur-swap up or down when +/− is tapped | 0.35 s | smoothOut | `AnimatedSwitcher` with fade, slide and blur |
| 15 | Recipe, Basket | **Check draw:** the circle fills and the check mark draws along its path | 0.35 s | smoothOut | `CustomPainter` using `PathMetric.extractPath` |
| 16 | Recipe | **Button morph:** "Add 6 to basket" becomes an outlined "In your basket · View" | 0.45 s | spring | `AnimatedSwitcher` with scale 0.9 and blur |
| 17 | Nutrition | **Sliding day pill** | 0.5 s | spring | `AnimatedPositioned` |
| 18 | Nutrition | **Rolling kcal digits:** each digit rolls like a drum, staggered 60 ms per digit | 0.9 s | softSpring | Column of 0–9 per digit inside a `ClipRect` with `AnimatedSlide`, or the `animated_flip_counter` package |
| 19 | Nutrition | **Concentric rings** animate to new values, staggered 0 / 0.1 / 0.2 s | 1.1 s | softSpring | `TweenAnimationBuilder` per ring |
| 20 | Nutrition | **Meal list swap:** rows blur in with a 70 ms stagger when the day changes | 0.5 s | smoothOut | `flutter_animate` with `interval` |
| 21 | Basket | **Market selector pill** | 0.5 s | spring | `AnimatedPositioned` |
| 22 | Basket | **Switch double bounce:** the thumb overshoots 6 px, comes back 3 px, then settles | 0.55 s | `Cubic(.3,.7,.4,1)` | `TweenSequence` |
| 23 | Basket | **Sheen sweep** across the Order button | 2.6 s loop at 1 s delay | ease-in-out | `ShaderMask` or a moving translucent bar |
| 24 | Basket | **Toast:** rises 30 px from 0.9 scale out of an 8 px blur, then hides after 3.2 s | 0.5 s | spring | `OverlayEntry` plus `flutter_animate` |
| 25 | Cook | **Story progress bar:** finished steps are full, and the current step fills with the timer | 0.6 s per change | smoothOut | `AnimatedFractionallySizedBox` |
| 26 | Cook | **Timer ring:** fills linearly every second and turns saffron when the time is up | 1 s linear | linear | `CustomPainter` with `Timer.periodic` |
| 27 | Cook | **Directional step swap:** text slides ±40 px from the side you navigate toward, out of a 10 px blur; ingredient chips pop in with a 70 ms stagger | 0.55 s; chips 0.45 s | smoothOut / spring | `AnimatedSwitcher` with a direction-aware `SlideTransition` |
| 28 | Cook | **Done morph:** the last step's button bounces into "Done · log this meal" | 0.5 s | spring | Scale 0.6 → 1.15 → 1 |
| 29 | All | **Press feedback:** buttons scale to 0.92–0.97 while pressed | 0.2 s | spring | A `GestureDetector` with an `AnimatedScale` wrapper widget |
| 30 | All tabs | **Sliding nav pill:** the olive pill slides from the open tab to the tapped one and stretches to fit its label, which fades in. Added in task 2.9, not in the HTML | 0.5 s | spring; label fade smoothOut | `AnimatedPositioned` behind the items, `AnimatedContainer` item widths |
| 31 | Welcome | **Slide to start:** drag the knob to the right; past 70% it runs to the end and opens Discover, otherwise it slides back. The label and arrows fade as the knob moves. A tap does the same, for people who can't drag. Added in task 2.9 | 0.35 s | smoothOut | Horizontal-drag `GestureDetector` driving an `AnimationController` |

## 5. Screens and navigation

1. **Welcome** (`Main.dc.html`) → Start cooking → Home. The app adds a small AZ / RU / EN switch, which is not in the HTML.
2. **Discover** (`Home.dc.html`): kitchens, tonight's recipe card, today's kcal, bottom nav
3. **Recipe detail** (`Recipe.dc.html`): servings stepper, macros, ingredients checklist, How to make, Add to basket
4. **Nutrition diary** (`Nutrition.dc.html`): week strip, rings, meals
5. **Basket** (`Basket.dc.html`): grouped shopping list and markets (coming soon)
6. **How to make** (`Cook.dc.html`): step-by-step cooking mode with timers

Bottom nav is a floating dark pill (`ink`) with 4 items: Discover, Diary, Basket and Profile. The active item expands into a `oliveLight` pill with a label, and the pill slides between tabs (animation 30).

## 6. Using this with Claude Code

1. This file lives at `docs/DESIGN.md`; the screens live in `design/screens/`.
2. The CLAUDE.md in this package already tells Claude Code to follow this file.
3. Build one screen at a time, starting with the theme. For example: "Read docs/DESIGN.md and create lib/core/theme/app_theme.dart with the colors, text styles and curves." Then: "Build the Welcome screen from design/screens/Main.dc.html with animations 1–5."
4. To see a screen while you build, open the canvas link at the top of this file and press Play.
