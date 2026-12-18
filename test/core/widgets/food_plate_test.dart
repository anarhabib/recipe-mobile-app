import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/theme/app_food_colors.dart';
import 'package:mise/core/widgets/food_plate.dart';

void main() {
  testWidgets('has the size it was given', (tester) async {
    await tester.pumpWidget(
      const Center(
        child: FoodPlate(
          size: 120,
          colors: [AppFoodColors.rice, AppFoodColors.greens],
        ),
      ),
    );

    expect(tester.getSize(find.byType(FoodPlate)), const Size(120, 120));
  });
}
