import 'package:flutter/painting.dart';
import 'package:mise/core/theme/app_radii.dart';

/// Sizes of the glass tab bar, from `design/screens/NavBar.dc.html`
/// (`docs/DESIGN.md` §1c v3.1).
///
/// They place one component, so they live here and not in `AppSpacing`.
abstract final class NavLayout {
  /// The tab bar and the Search circle side by side. Narrower phones shrink
  /// the whole row.
  static const double rowWidth = 350;

  /// Height of the tab bar and of the Search circle.
  static const double height = 68;

  /// One tab circle, and the space between two of them.
  static const double circle = 58;
  static const double circleGap = 8;

  /// From one tab circle's left edge to the next one's.
  static const double slot = circle + circleGap;

  /// From the bar's outer edge to the circles: 4 px of padding plus the
  /// 1 px glass line.
  static const double barInset = (height - circle) / 2;

  /// The bar's corners are concentric with the circles: 29 + 5 = 34.
  static final BorderRadius barRadius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(circle / 2)),
    barInset,
  );

  /// The Search circle, and the field it stretches into.
  static const double searchClosed = height;
  static const double searchOpen = 270;

  /// The bar at the left of a wide screen: its four circles, and the whole
  /// column with the Search circle below it.
  static const double railGap = 16;
  static const double railBar = circle * 4 + circleGap * 3 + barInset * 2;
  static const double railHeight = railBar + railGap + searchClosed;

  static const double tabIcon = 24;

  /// How far the basket's number sticks out at the top and right. The middle
  /// of its 20 px circle is then on the tab circle's edge, at 45°, clear of
  /// the icon.
  static const double badgeOut = 1.5;
  static const double searchIcon = 24;
  static const double fieldIcon = 20;
  static const double closeIcon = 16;

  /// The round close button in the search field is drawn at 44 px inside a
  /// 48 px tap area.
  static const double closeButton = 44;

  /// Opacity of the close button's round background.
  static const double closeFill = 0.08;
}
