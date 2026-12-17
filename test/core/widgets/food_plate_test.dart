import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/theme/app_food_colors.dart';
import 'package:mise/core/widgets/food_plate.dart';

void main() {
  Future<void> pumpPlate(
    WidgetTester tester, {
    required bool disableAnimations,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: const Center(
          child: FoodPlate(
            size: 120,
            colors: [AppFoodColors.rice, AppFoodColors.greens],
          ),
        ),
      ),
    );
  }

  double turns(WidgetTester tester) {
    final finder = find.descendant(
      of: find.byType(FoodPlate),
      matching: find.byType(RotationTransition),
    );

    return tester.widget<RotationTransition>(finder).turns.value;
  }

  testWidgets('has the size it was given', (tester) async {
    await pumpPlate(tester, disableAnimations: true);

    expect(tester.getSize(find.byType(CustomPaint).last), const Size(120, 120));
  });

  testWidgets('turns slowly when animations are on', (tester) async {
    await pumpPlate(tester, disableAnimations: false);

    await tester.pump(const Duration(seconds: 12));

    expect(turns(tester), closeTo(0.25, 0.01));
  });

  testWidgets('stays still when animations are off', (tester) async {
    await pumpPlate(tester, disableAnimations: true);

    await tester.pump(const Duration(seconds: 12));

    expect(turns(tester), 0);
  });
}
