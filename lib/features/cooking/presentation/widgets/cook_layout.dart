import 'package:flutter/painting.dart';
import 'package:nush/core/theme/app_radii.dart';

/// Sizes of How to make, from `design/screens/Cook.dc.html`.
abstract final class CookLayout {
  /// The photo covers this share of the screen's height, from the top.
  static const double photoShare = 520 / 844;
  static const double photoOpacity = 0.55;

  /// How dark the shade over the photo is at the top and in its middle. At
  /// the bottom it is solid, so the photo melts into the background.
  static const double shadeTop = 0.55;
  static const double shadeMiddle = 0.35;

  /// On a wide screen the photo takes 5 of 12 parts of the width.
  static const int photoFlex = 5;
  static const int stepFlex = 7;

  // The list of all steps on a wide screen. The rows' corners run parallel
  // to the card's.
  static const double listFill = 0.08;
  static const double listInset = 6;
  static const BorderRadius listRowRadius = AppRadii.listCardSmall;
  static final BorderRadius listRadius = AppRadii.concentric(
    listRowRadius,
    listInset,
  );

  static const double segmentHeight = 4;
  static const double segmentGap = 5;

  /// The current step shows at least this much of its segment.
  static const double segmentMinFill = 0.06;

  static const double closeIcon = 20;

  /// The ring's box. The ring itself is a little smaller.
  static const double timerSize = 250;
  static const double ringSize = 238;
  static const double ringWidth = 14;
  static const double ringEnterScale = 0.96;

  /// The fine dashes along the empty ring.
  static const double dashLength = 2;
  static const double dashGap = 9;
  static const double dashWidth = 2;

  static const double timerGap = 4;
  static const double timerIcon = 18;

  static const double pulseSize = 8;
  static const double pulseSpread = 7;
  static const double pulseOpacity = 0.6;

  /// How far the step text slides.
  static const double stepShift = 24;

  /// On a step without a timer the photo shows in the ring's place, but
  /// never takes more than this share of the space.
  static const double photoGapShare = 0.4;

  static const double chipIcon = 18;
  static const double chipPad = 7;
  static const double chipRise = 10;

  static const double backIcon = 28;
  static const double actionIcon = 20;
  static const double disabledOpacity = 0.4;
  static const double bottomGap = 32;

  /// The last step's button: it grows from this size.
  static const double doneStart = 0.96;

  /// A sideways swipe faster than this (pixels per second) changes the step.
  static const double swipeSpeed = 300;
}
