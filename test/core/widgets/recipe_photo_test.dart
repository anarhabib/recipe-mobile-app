import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/photos/photo_source.dart';
import 'package:nush/core/theme/app_food_colors.dart';
import 'package:nush/core/widgets/dish_mesh.dart';
import 'package:nush/core/widgets/recipe_photo.dart';

import '../../app/fake_photo.dart';

void main() {
  Future<void> pumpPhoto(
    WidgetTester tester, {
    String? image,
    Object? heroTag,
    String? semanticLabel,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [photoSourceProvider.overrideWithValue(FakePhoto.new)],
        child: Directionality(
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
      ),
    );
  }

  testWidgets('shows the photo inside the ring, at the given size', (
    tester,
  ) async {
    await pumpPhoto(tester, image: 'shah-plov.jpg');

    expect(tester.getSize(find.byType(RecipePhoto)), const Size(120, 120));
    expect(tester.getSize(find.byType(Image)).width, 120 - 6 * 2);
  });

  testWidgets('a recipe without a photo gets a mesh of its colors', (
    tester,
  ) async {
    await pumpPhoto(tester);

    expect(find.byType(Image), findsNothing);
    expect(find.byType(DishMesh), findsOneWidget);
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
