/// Every animation time, from the catalog in `docs/DESIGN.md` §4.
///
/// Names ending in `Delay` are waits before an animation starts. Names ending
/// in `Stagger` are the extra wait for each next item. Names ending in `Loop`
/// are one round of an animation that repeats.
///
/// The numbers in the comments are the catalog numbers.
abstract final class AppDurations {
  // Shared by several screens.

  /// How every block of content comes in, and how much later each next one
  /// starts.
  static const rise = Duration(milliseconds: 400);
  static const riseStagger = Duration(milliseconds: 100);

  /// 1: the olive screen with the logo holds still, then it shrinks,
  /// rises and sits down on the logo badge. After the first start the hold is
  /// shorter.
  static const openingHold = Duration(milliseconds: 500);
  static const openingHoldShort = Duration(milliseconds: 200);
  static const openingLand = Duration(milliseconds: 950);

  /// The first photos still aren't there after this long: the opening says
  /// that the internet is missing or slow, and keeps waiting.
  static const openingPatience = Duration(seconds: 8);

  /// 47: a photo from the server fades in when it has loaded.
  static const photoFade = Duration(milliseconds: 300);

  /// The longest a tapped card waits for its photo before the recipe opens.
  static const photoWait = Duration(milliseconds: 300);

  /// 49: the logo's dots while something loads: one round, and how fast they
  /// leave at the end.
  static const loaderLoop = Duration(milliseconds: 1600);
  static const loaderLeave = Duration(milliseconds: 200);

  /// A loading sign waits this long, so a quick load never shows one. Not in
  /// the catalog.
  static const spinnerDelay = Duration(milliseconds: 500);

  /// 29
  static const press = Duration(milliseconds: 150);
  static const pressRelease = Duration(milliseconds: 300);

  /// 17
  static const pillSlide = Duration(milliseconds: 400);

  /// 50: a swiped row settles open or closed; a removed one leaves to the
  /// left, and then its space closes.
  static const removeSettle = Duration(milliseconds: 350);
  static const removeSlide = Duration(milliseconds: 250);
  static const removeCollapse = Duration(milliseconds: 250);

  /// 51: waits for [swipeNudgeDelay] first.
  static const removeHint = Duration(milliseconds: 1400);

  /// 14
  static const numberSwap = Duration(milliseconds: 350);

  /// 15
  static const checkDraw = Duration(milliseconds: 350);

  /// 30
  static const navSlide = Duration(milliseconds: 400);

  /// A tab circle's glass fades to clear, and its icon turns ink.
  static const navFill = Duration(milliseconds: 300);

  /// 33
  static const searchMorph = Duration(milliseconds: 400);
  static const searchFade = Duration(milliseconds: 250);
  static const searchFadeDelay = Duration(milliseconds: 150);

  /// 10
  static const flyToBasket = Duration(milliseconds: 600);
  static const badgePop = Duration(milliseconds: 300);
  static const badgePopDelay = Duration(milliseconds: 600);

  /// 24
  static const toastEnter = Duration(milliseconds: 500);
  static const toastExit = Duration(milliseconds: 250);
  static const toastVisible = Duration(milliseconds: 3200);

  /// A list page, such as Photo credits, fades in over the tabs, and out a
  /// little faster. Not in the catalog.
  static const pageFadeIn = Duration(milliseconds: 400);
  static const pageFadeOut = Duration(milliseconds: 250);

  // Welcome.

  /// 2: the next page slides in and its photo fades over the last one.
  static const welcomePage = Duration(milliseconds: 450);

  /// 4
  static const pageDot = Duration(milliseconds: 300);

  // Discover.

  /// 6
  static const chipSelect = Duration(milliseconds: 300);

  /// 39: the card flies away, or springs back after a short swipe.
  static const swipeAway = Duration(milliseconds: 320);
  static const swipeBack = Duration(milliseconds: 400);

  /// 40
  static const swipeNudge = Duration(milliseconds: 1500);
  static const swipeNudgeDelay = Duration(milliseconds: 1200);

  /// 9
  static const likePulse = Duration(milliseconds: 450);

  /// 34
  static const kitchenRowReveal = Duration(milliseconds: 400);

  /// 35
  static const arrowLoop = Duration(milliseconds: 550);

  // Recipe detail.

  /// 11. The photo's flight is the route change, so [heroEnter] is also
  /// how long opening Recipe detail takes.
  static const heroEnter = Duration(milliseconds: 500);
  static const sheetRise = Duration(milliseconds: 400);
  static const sheetRiseDelay = Duration(milliseconds: 150);

  /// 38
  static const sheetSettle = Duration(milliseconds: 350);

  /// Going back from Recipe detail. Not in the catalog: leaving should feel
  /// quicker than arriving.
  static const heroReturn = Duration(milliseconds: 350);

  /// The nutrition card and each ingredient row rise in after the sheet.
  /// From `Recipe.dc.html`, not in the catalog.
  static const nutritionCardDelay = Duration(milliseconds: 300);
  static const ingredientDelay = Duration(milliseconds: 450);

  /// An ingredient row's fill changes when it is ticked. From the HTML.
  static const rowFill = Duration(milliseconds: 250);

  /// 13
  static const calorieRing = Duration(milliseconds: 900);
  static const calorieRingDelay = Duration(milliseconds: 400);
  static const macroBar = Duration(milliseconds: 700);
  static const macroBarDelay = Duration(milliseconds: 450);
  static const macroBarStagger = Duration(milliseconds: 100);

  /// 16
  static const buttonMorph = Duration(milliseconds: 300);

  // Diary.

  /// 18
  static const digitRoll = Duration(milliseconds: 600);
  static const digitStagger = Duration(milliseconds: 40);

  /// 19
  static const diaryRing = Duration(milliseconds: 800);
  static const diaryRingStagger = Duration(milliseconds: 100);

  // Basket.

  /// 21
  static const strikeDraw = Duration(milliseconds: 400);

  /// 22
  static const switchGlide = Duration(milliseconds: 350);

  /// 23
  static const glint = Duration(milliseconds: 1400);
  static const glintDelay = Duration(milliseconds: 700);

  /// 36
  static const orderMorph = Duration(milliseconds: 400);
  static const orderLabelFade = Duration(milliseconds: 300);
  static const orderSpinLoop = Duration(milliseconds: 800);

  /// 42
  static const orderSheetEnter = Duration(milliseconds: 400);
  static const orderSheetExit = Duration(milliseconds: 250);

  // How to make.

  /// The screen slides up over Recipe detail, and down again a little
  /// faster. Not in the catalog.
  static const cookEnter = Duration(milliseconds: 400);
  static const cookReturn = Duration(milliseconds: 300);

  /// The timer ring grows in, and the dot next to it pulses while the
  /// timer runs. From `Cook.dc.html`, not in the catalog.
  static const timerRingEnter = Duration(milliseconds: 400);
  static const timerPulseLoop = Duration(milliseconds: 1600);

  /// 25
  static const storyProgress = Duration(milliseconds: 400);

  /// 26
  static const timerTick = Duration(seconds: 1);

  /// 27
  static const stepSwap = Duration(milliseconds: 400);
  static const chipPopDelay = Duration(milliseconds: 150);
  static const chipPop = Duration(milliseconds: 300);
  static const chipStagger = Duration(milliseconds: 60);

  /// 28
  static const doneMorph = Duration(milliseconds: 300);
}
