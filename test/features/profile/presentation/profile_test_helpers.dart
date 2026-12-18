import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Phone sizes every screen must fit: the design's and a small one.
const phoneSizes = [Size(390, 844), Size(360, 640)];

void setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// A button or link, found by its screen reader name.
Finder control(String label) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        (widget.properties.button == true || widget.properties.link == true) &&
        widget.properties.label == label,
  );
}
