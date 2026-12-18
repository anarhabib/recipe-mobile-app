import 'dart:math' as math;

/// Sizes of How to make, from `design/screens/Cook.dc.html`.
abstract final class CookLayout {
  /// The photo covers this share of the screen's height, from the top.
  static const double photoShare = 520 / 844;
  static const double photoOpacity = 0.55;

  /// How dark the shade over the photo is at the top and in its middle. At
  /// the bottom it is solid, so the photo melts into the background.
  static const double shadeTop = 0.55;
  static const double shadeMiddle = 0.35;

  static const double segmentHeight = 4;
  static const double segmentGap = 5;

  /// The current step shows at least this much of its segment.
  static const double segmentMinFill = 0.06;

  static const double closeIcon = 20;

  /// The ring's box. The ring itself is a little smaller.
  static const double timerSize = 250;
  static const double ringSize = 238;
  static const double ringWidth = 14;
  static const double ringEnterScale = 0.8;

  /// The ring starts turned back by 30 degrees.
  static const double ringEnterTurn = -math.pi / 6;

  /// The fine dashes along the empty ring.
  static const double dashLength = 2;
  static const double dashGap = 9;
  static const double dashWidth = 2;

  static const double timerGap = 4;
  static const double timerIcon = 18;

  static const double pulseInset = 26;
  static const double pulseSize = 14;
  static const double pulseSpread = 22;
  static const double pulseOpacity = 0.6;

  /// How far the step text slides, and how blurry it starts.
  static const double stepShift = 40;
  static const double stepBlur = 10;

  /// On a step without a timer the photo shows in the ring's place, but
  /// never takes more than this share of the space.
  static const double photoGapShare = 0.4;

  static const double chipIcon = 18;
  static const double chipPad = 7;
  static const double chipRise = 10;
  static const double chipScale = 0.9;

  static const double backIcon = 28;
  static const double actionIcon = 20;
  static const double disabledOpacity = 0.4;
  static const double bottomGap = 32;

  /// The last step's button: it starts small, gets too big, then settles.
  static const double doneStart = 0.6;
  static const double donePeak = 1.15;

  /// A sideways swipe faster than this (pixels per second) changes the step.
  static const double swipeSpeed = 300;
}
