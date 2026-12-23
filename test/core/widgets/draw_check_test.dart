import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/widgets/draw_check.dart';

void main() {
  Future<void> pumpCheck(
    WidgetTester tester, {
    required bool checked,
    bool disableAnimations = false,
  }) {
    return tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Center(
          child: DrawCheck(
            checked: checked,
            color: AppColors.olive,
            markColor: AppColors.surface,
          ),
        ),
      ),
    );
  }

  // The check box: the fill and the ring, then the mark once it draws.
  Finder box() => find.byType(DrawCheck);

  testWidgets('starts in its state without animating', (tester) async {
    await pumpCheck(tester, checked: true);

    expect(
      box(),
      paints
        ..circle()
        ..circle()
        ..path(),
    );
    expect(tester.getSize(find.byType(CustomPaint).last), const Size(24, 24));
  });

  testWidgets('draws the check over its duration', (tester) async {
    await pumpCheck(tester, checked: false);
    expect(
      box(),
      isNot(
        paints
          ..circle()
          ..circle()
          ..path(),
      ),
    );

    await pumpCheck(tester, checked: true);
    await tester.pump(AppDurations.checkDraw ~/ 3);

    expect(
      box(),
      paints
        ..circle()
        ..circle()
        ..path(),
    );
  });

  testWidgets('is checked at once when animations are off', (tester) async {
    await pumpCheck(tester, checked: false, disableAnimations: true);
    await pumpCheck(tester, checked: true, disableAnimations: true);
    await tester.pump();

    expect(
      box(),
      paints
        ..circle()
        ..circle()
        ..path(),
    );
  });

  testWidgets('is hidden from screen readers', (tester) async {
    await pumpCheck(tester, checked: true);

    expect(
      find.descendant(
        of: find.byType(DrawCheck),
        matching: find.byType(ExcludeSemantics),
      ),
      findsOneWidget,
    );
  });
}
