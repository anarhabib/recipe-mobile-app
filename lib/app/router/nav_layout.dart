/// Sizes of the glass tab bar, from `design/screens/NavBar.dc.html`.
///
/// They place one component, so they live here and not in `AppSpacing`.
abstract final class NavLayout {
  /// Height of the tab pill and of the Search button.
  static const double height = 64;

  /// Width of the tab pill with its 4 tabs, and of the open search field.
  static const double openWidth = 274;

  /// The Search button, and the tab pill while search is open.
  static const double closedWidth = height;

  /// Space between the tab pill and the Search button.
  static const double gap = 12;

  /// Space between the pill's edge and the sliding capsule.
  static const double capsuleInsetX = 4;
  static const double capsuleInsetY = 5;
  static const double capsuleRadius = 27;

  static const double tabIcon = 27;
  static const double searchIcon = 26;
  static const double fieldIcon = 20;
  static const double backIcon = 24;
  static const double closeIcon = 16;

  /// The olive dot under the open tab's icon.
  static const double dot = 5;
  static const double dotGap = 4;

  /// How far the open icon moves up, so the icon and its dot together are
  /// centered while closed icons stay in the middle.
  static const double activeLift = (dotGap + dot) / 2;

  /// The dot's center, below the middle of the tab: under the lifted icon,
  /// after the gap.
  static const double dotOffset = tabIcon / 2 + dotGap + dot / 2 - activeLift;

  /// The open tab's icon grows a little.
  static const double activeIconScale = 1.06;

  /// The lens press: tab bar buttons grow while pressed (animation 32).
  static const double lensScale = 1.12;

  /// The round close button in the search field is drawn at 44 px inside a
  /// 48 px tap area.
  static const double closeButton = 44;

  /// Opacity of the light olive fill inside the open tab's icon.
  static const double activeIconFill = 0.18;

  /// Opacity of the close button's round background.
  static const double closeFill = 0.08;

  /// Opacity of the sliding capsule's olive tint.
  static const double capsuleFill = 0.62;

  /// Opacity of the capsule's top highlight.
  static const double capsuleHighlight = 0.7;
}
