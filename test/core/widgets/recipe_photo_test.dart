import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/theme/app_food_colors.dart';
import 'package:mise/core/widgets/food_plate.dart';
import 'package:mise/core/widgets/recipe_photo.dart';

void main() {
  Future<void> pumpPhoto(
    WidgetTester tester, {
    String? image,
    Object? heroTag,
    String? semanticLabel,
  }) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: .ltr,
        child: Center(
          child: RecipePhoto(
            image: image,
            fallbackColors: const [AppFoodColors.rice, AppFoodColors.lamb],
            size: 120,
            heroTag: heroTag,
            semanticLabel: semanticLabel,
          ),
        ),
      ),
    );
  }

  testWidgets('shows the photo inside the ring, at the given size', (
    tester,
  ) async {
    await pumpPhoto(tester, image: 'assets/images/recipes/shah-plov.jpg');

    expect(tester.getSize(find.byType(RecipePhoto)), const Size(120, 120));
    final photo = tester.widget<Image>(find.byType(Image));
    expect(photo.width, 120 - 6 * 2);
  });

  testWidgets('a recipe without a photo gets the drawn plate', (tester) async {
    await pumpPhoto(tester);

    expect(find.byType(Image), findsNothing);
    expect(find.byType(FoodPlate), findsOneWidget);
  });

  testWidgets('flies to the next screen only with a hero tag', (tester) async {
    await pumpPhoto(tester);
    expect(find.byType(Hero), findsNothing);

    await pumpPhoto(tester, heroTag: 'photo-shah-plov');
    expect(find.byType(Hero), findsOneWidget);
  });

  testWidgets('screen readers hear the label as an image', (tester) async {
    await pumpPhoto(tester, semanticLabel: 'Şah plov');

    expect(
      tester.getSemantics(find.bySemanticsLabel('Şah plov')),
      isSemantics(label: 'Şah plov', isImage: true),
    );
  });
}
