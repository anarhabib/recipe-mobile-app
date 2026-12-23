import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/widgets/two_pane.dart';

const _start = Key('start');
const _end = Key('end');

Future<void> _pump(
  WidgetTester tester, {
  required Size size,
  List<DisplayFeature> creases = const [],
  double left = 20,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1
    ..displayFeatures = creases;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    Directionality(
      textDirection: .ltr,
      child: Padding(
        padding: .only(left: left, right: 20),
        child: const TwoPane(
          start: SizedBox(key: _start, height: 10),
          end: SizedBox(key: _end, height: 10),
        ),
      ),
    ),
  );
}

DisplayFeature _crease(Rect bounds) {
  return DisplayFeature(
    bounds: bounds,
    type: DisplayFeatureType.fold,
    state: DisplayFeatureState.postureFlat,
  );
}

void main() {
  group('TwoPane', () {
    testWidgets('shares the width without a crease', (tester) async {
      await _pump(tester, size: const Size(824, 600));

      expect(tester.getRect(find.byKey(_start)).width, 380);
      expect(tester.getRect(find.byKey(_end)).left, 424);
    });

    testWidgets('puts the gap in the middle of a thin crease', (tester) async {
      await _pump(
        tester,
        size: const Size(674, 841),
        creases: [_crease(const .fromLTRB(337, 0, 337, 841))],
      );

      expect(tester.getRect(find.byKey(_start)).right, 325);
      expect(tester.getRect(find.byKey(_end)).left, 349);
    });

    testWidgets('leaves a wide crease free, also next to the tab bar', (
      tester,
    ) async {
      await _pump(
        tester,
        size: const Size(951, 669),
        creases: [_crease(const .fromLTRB(455, 0, 495, 669))],
        left: 108,
      );

      expect(tester.getRect(find.byKey(_start)).right, 455);
      expect(tester.getRect(find.byKey(_end)).left, 495);
    });
  });
}
