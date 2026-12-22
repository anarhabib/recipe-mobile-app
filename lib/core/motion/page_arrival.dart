import 'package:flutter/widgets.dart';

/// A page that slides in as a whole, as on an iPhone. What is on it when it
/// starts comes in with the page, so its `RiseIn`s don't play on top of the
/// slide. What appears once the page is there still rises in.
class PageArrival extends InheritedWidget {
  const new({required super.child, super.key});

  /// Whether [context] is on such a page while it is still sliding in.
  static bool isArriving(BuildContext context) {
    if (context.getInheritedWidgetOfExactType<PageArrival>() == null) {
      return false;
    }

    final route = ModalRoute.of(context);
    if (route == null) return false;

    // While Flutter looks for flying photos the page is offstage, and its
    // animation then says that it has ended.
    return route.offstage || !(route.animation?.isCompleted ?? true);
  }

  @override
  bool updateShouldNotify(PageArrival oldWidget) => false;
}
