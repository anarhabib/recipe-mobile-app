import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/widgets/fly_to_target.dart';

void main() {
  final target = GlobalKey();

  Future<void> pumpScene(
    WidgetTester tester, {
    required bool disableAnimations,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: MaterialApp(
          home: Stack(
            children: [
              const Positioned(
                left: 20,
                top: 20,
                child: SizedBox.square(dimension: 40, child: _Launcher()),
              ),
              Positioned(
                right: 20,
                bottom: 20,
                child: SizedBox.square(key: target, dimension: 40),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> launch(WidgetTester tester) {
    final arrived = Completer<bool>();
    final from = tester.element(find.byType(_Launcher));
    unawaited(
      FlyToTarget.fly(
        from,
        to: target,
        color: AppColors.saffron,
      ).then((_) => arrived.complete(true)),
    );

    return arrived.future;
  }

  // The flying dot: a circle drawn in the overlay.
  Finder dot() {
    return find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is BoxDecoration &&
          (widget.decoration as BoxDecoration).color == AppColors.saffron,
    );
  }

  testWidgets('a dot flies to the target, then goes away', (tester) async {
    await pumpScene(tester, disableAnimations: false);
    var hasArrived = false;
    unawaited(launch(tester).then((_) => hasArrived = true));
    await tester.pump();

    final start = tester.getCenter(dot());
    await tester.pump(AppDurations.flyToBasket * 0.9);
    final nearEnd = tester.getCenter(dot());
    final end = tester.getCenter(find.byKey(target));

    expect((nearEnd - end).distance, lessThan((start - end).distance));

    await tester.pumpAndSettle();

    expect(dot(), findsNothing);
    expect(hasArrived, isTrue);
  });

  testWidgets('arrives at once when animations are off', (tester) async {
    await pumpScene(tester, disableAnimations: true);
    var hasArrived = false;

    unawaited(launch(tester).then((_) => hasArrived = true));
    await tester.pump();

    expect(dot(), findsNothing);
    expect(hasArrived, isTrue);
  });
}

class _Launcher extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
