/// Widths and distances for tablets and open foldables
/// (`docs/DESIGN.md` §3b). On phones nothing here is reached.
abstract final class AppLayout {
  /// Below this, on the screen's shorter side, the app is a phone app.
  static const double mediumFrom = 600;

  /// From this usable width, the tab bar moves to the left and a page can
  /// be two panes. An open Pixel Fold (841) stays below it, and an open
  /// iPhone Duo (867 without its system column) is above it.
  static const double expandedFrom = 860;

  /// The widest a single column gets, such as Profile or the Basket.
  static const double contentMax = 640;

  /// The widest a bottom sheet, a deck without a neighbor and a toast get.
  static const double sheetMax = 560;
  static const double deckMax = 460;
  static const double toastMax = 420;

  /// The tab bar on the left: its distance from the edge, and all the space
  /// it takes from the page.
  static const double railSide = 16;
  static const double railSpace = 88;

  /// The search field over a page with the tab bar on the left, and the
  /// space the results leave for it.
  static const double searchField = 360;
  static const double searchSpace = 80;

  /// Between two panes, and between the cards in a grid.
  static const double paneGap = 24;
  static const double gridGap = 14;
}
