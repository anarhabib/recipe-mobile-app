import 'package:flutter/widgets.dart';
import 'package:mise/core/widgets/nush_badge.dart';

/// The place of the first [NushBadge] below [context] on the screen, or
/// null when the screen has none.
Rect? findBadgePlace(BuildContext context) {
  Rect? found;

  void visit(Element element) {
    if (found != null) return;
    if (element.widget is! NushBadge) return element.visitChildren(visit);

    final box = element.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      found = box.localToGlobal(Offset.zero) & box.size;
    }
  }

  context.visitChildElements(visit);

  return found;
}
