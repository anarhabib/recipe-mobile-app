/// Every animation time, from the catalog in `docs/DESIGN.md` §4.
///
/// Names ending in `Delay` are waits before an animation starts. Names ending
/// in `Stagger` are the extra wait for each next item. Names ending in `Loop`
/// are one round of an animation that repeats.
///
/// The numbers in the comments are the catalog numbers.
abstract final class AppDurations {
  // Shared by several screens.

  /// 29
  static const press = Duration(milliseconds: 200);

  /// 17
  static const pillSlide = Duration(milliseconds: 500);

  /// 14
  static const numberSwap = Duration(milliseconds: 350);

  /// 15
  static const checkDraw = Duration(milliseconds: 350);

  /// 30
  static const navSlide = Duration(milliseconds: 550);
  static const navCircleIntro = Duration(milliseconds: 700);
  static const navCircleIntroDelay = Duration(milliseconds: 150);

  /// A tab circle's glass fades to clear, and its icon turns ink.
  static const navFill = Duration(milliseconds: 300);

  /// 32
  static const lensPress = Duration(milliseconds: 250);

  /// 33
  static const searchMorph = Duration(milliseconds: 600);
  static const searchFade = Duration(milliseconds: 350);
  static const searchFadeDelay = Duration(milliseconds: 200);

  /// 10
  static const flyToBasket = Duration(milliseconds: 800);
  static const badgePop = Duration(milliseconds: 500);
  static const badgePopDelay = Duration(milliseconds: 600);

  /// 24
  static const toastEnter = Duration(milliseconds: 700);
  static const toastExit = Duration(milliseconds: 350);
  static const toastVisible = Duration(milliseconds: 3200);

  /// A list page, such as Photo credits, fades in over the tabs, and out a
  /// little faster. Not in the catalog.
  static const pageFadeIn = Duration(milliseconds: 400);
  static const pageFadeOut = Duration(milliseconds: 250);

  // Welcome.

  /// 1
  static const splash = Duration(milliseconds: 1600);

  /// 2: the full-screen photo settles after the splash.
  static const photoSettle = Duration(milliseconds: 1400);
  static const photoSettleDelay = Duration(milliseconds: 1100);

  /// 3
  static const headlineReveal = Duration(milliseconds: 800);
  static const headlineDelay = Duration(milliseconds: 1450);
  static const headlineStagger = Duration(milliseconds: 150);

  /// 31
  static const knobSlide = Duration(milliseconds: 350);

  /// 5
  static const ctaPulseLoop = Duration(milliseconds: 1800);
  static const chevronLoop = Duration(milliseconds: 1400);
  static const chevronStagger = Duration(milliseconds: 200);

  // Discover.

  /// Each block of Discover rises in, a little after the one above it.
  /// From `Home.dc.html`, not in the catalog.
  static const discoverRise = Duration(milliseconds: 600);
  static const discoverHeadlineDelay = Duration(milliseconds: 60);
  static const discoverCategoriesDelay = Duration(milliseconds: 120);

  /// 6
  static const chipSelect = Duration(milliseconds: 300);

  /// 7
  static const cardReveal = Duration(milliseconds: 600);
  static const cardPhotoSettle = Duration(milliseconds: 1200);
  static const cardPill = Duration(milliseconds: 600);
  static const cardPillDelay = Duration(milliseconds: 250);
  static const cardStagger = Duration(milliseconds: 80);

  /// 39: the card flies away, or springs back after a short swipe.
  static const swipeAway = Duration(milliseconds: 320);
  static const swipeBack = Duration(milliseconds: 450);

  /// 40
  static const swipeNudge = Duration(milliseconds: 1500);
  static const swipeNudgeDelay = Duration(milliseconds: 1200);

  /// 9
  static const likeBurst = Duration(milliseconds: 600);

  /// 8
  static const cardPress = Duration(milliseconds: 250);

  /// 34
  static const kitchenRowReveal = Duration(milliseconds: 400);

  /// 35
  static const arrowLoop = Duration(milliseconds: 550);

  // Recipe detail.

  /// 11. The photo's flight is the route change, so [heroEnter] is also
  /// how long opening Recipe detail takes.
  static const heroEnter = Duration(milliseconds: 1100);
  static const sheetRise = Duration(milliseconds: 800);
  static const sheetRiseDelay = Duration(milliseconds: 200);

  /// 38
  static const sheetSettle = Duration(milliseconds: 350);

  /// Going back from Recipe detail. Not in the catalog: leaving should feel
  /// quicker than arriving.
  static const heroReturn = Duration(milliseconds: 450);

  /// The nutrition card and each ingredient row rise in after the sheet.
  /// From `Recipe.dc.html`, not in the catalog.
  static const recipeRise = Duration(milliseconds: 500);
  static const nutritionCardDelay = Duration(milliseconds: 600);
  static const ingredientDelay = Duration(milliseconds: 700);
  static const ingredientStagger = Duration(milliseconds: 60);

  /// An ingredient row's fill changes when it is ticked. From the HTML.
  static const rowFill = Duration(milliseconds: 250);

  /// 12
  static const steamLoop = Duration(seconds: 3);
  static const steamStagger = Duration(seconds: 1);

  /// 13
  static const calorieRing = Duration(milliseconds: 1400);
  static const calorieRingDelay = Duration(milliseconds: 800);
  static const macroBar = Duration(milliseconds: 1000);
  static const macroBarDelay = Duration(milliseconds: 900);
  static const macroBarStagger = Duration(milliseconds: 100);

  /// 16
  static const buttonMorph = Duration(milliseconds: 450);

  // Diary.

  /// The header, the week and the ring card rise in one after another.
  /// From `Nutrition.dc.html`, not in the catalog.
  static const diaryRise = Duration(milliseconds: 600);
  static const diaryRiseStagger = Duration(milliseconds: 60);

  /// 18
  static const digitRoll = Duration(milliseconds: 900);
  static const digitStagger = Duration(milliseconds: 60);

  /// 19
  static const diaryRing = Duration(milliseconds: 1100);
  static const diaryRingStagger = Duration(milliseconds: 100);

  /// 20
  static const mealSwap = Duration(milliseconds: 500);
  static const mealStagger = Duration(milliseconds: 70);

  // Basket.

  /// The header, the recipes and the order card rise in one after another.
  /// From `Basket.dc.html`, not in the catalog.
  static const basketRise = Duration(milliseconds: 600);
  static const basketRiseStagger = Duration(milliseconds: 100);

  /// 21
  static const strikeDraw = Duration(milliseconds: 400);

  /// 41
  static const ownItemRise = Duration(milliseconds: 350);

  /// 22
  static const switchBounce = Duration(milliseconds: 550);

  /// 23
  static const glint = Duration(milliseconds: 1400);
  static const glintDelay = Duration(milliseconds: 700);

  /// 36
  static const orderMorph = Duration(milliseconds: 550);
  static const orderLabelFade = Duration(milliseconds: 300);
  static const orderSpinLoop = Duration(milliseconds: 800);

  /// 42
  static const orderSheetEnter = Duration(milliseconds: 400);
  static const orderSheetExit = Duration(milliseconds: 250);

  // Profile.

  /// The header and the cards rise in one after another, as on the Basket.
  /// Not in the catalog.
  static const profileRise = Duration(milliseconds: 600);
  static const profileRiseStagger = Duration(milliseconds: 80);

  // How to make.

  /// The screen slides up over Recipe detail, and down again a little
  /// faster. Not in the catalog.
  static const cookEnter = Duration(milliseconds: 500);
  static const cookReturn = Duration(milliseconds: 350);

  /// The timer ring turns and grows in, and the dot on it pulses while the
  /// timer runs. From `Cook.dc.html`, not in the catalog.
  static const timerRingEnter = Duration(milliseconds: 900);
  static const timerPulseLoop = Duration(milliseconds: 1600);

  /// 25
  static const storyProgress = Duration(milliseconds: 600);

  /// 26
  static const timerTick = Duration(seconds: 1);

  /// 27
  static const stepSwap = Duration(milliseconds: 550);
  static const chipPopDelay = Duration(milliseconds: 150);
  static const chipPop = Duration(milliseconds: 450);
  static const chipStagger = Duration(milliseconds: 70);

  /// 28
  static const doneMorph = Duration(milliseconds: 500);
}
