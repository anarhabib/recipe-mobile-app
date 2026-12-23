import 'package:flutter/widgets.dart';
import 'package:nush/core/layout/app_layout.dart';

/// How much room the app has right now. Folding a phone, turning a tablet
/// or sharing the screen with another app changes it while the app runs.
enum WindowSize {
  /// A phone, or a foldable's outer screen.
  compact,

  /// An open foldable or an upright tablet: two columns, tab bar below.
  medium,

  /// A tablet on its side or an open iPhone Duo: two panes, tab bar on the
  /// left.
  expanded;

  /// The window's size, and the same answer everywhere on the screen.
  static WindowSize of(BuildContext context) {
    // The view's own padding: a SafeArea or the tab bar above [context]
    // changes the one in MediaQuery.
    final view = View.of(context);
    final padding = view.padding;
    final taken = (padding.left + padding.right) / view.devicePixelRatio;

    return forSize(MediaQuery.sizeOf(context), taken: taken);
  }

  /// [taken] is the width the system keeps for itself, such as the column
  /// at the side of an open iPhone Duo.
  static WindowSize forSize(Size size, {double taken = 0}) {
    if (size.shortestSide < AppLayout.mediumFrom) return compact;
    if (size.width - taken < AppLayout.expandedFrom) return medium;

    return expanded;
  }

  bool get isCompact => this == compact;

  bool get isExpanded => this == expanded;
}
