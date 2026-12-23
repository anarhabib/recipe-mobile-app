import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:mise/features/stories/presentation/screens/recipe_share_screen.dart';
import 'package:mise/features/stories/presentation/widgets/recipe_story_card.dart';

import '../../../app/open_app.dart';
import '../../../app/seeded_recipe_repository.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../fake_story_sharer.dart';
import 'share_test_helpers.dart';

Future<void> _openRecipe(
  WidgetTester tester, {
  FakeStorySharer? sharer,
  String language = 'az',
  Size size = const Size(390, 844),
}) async {
  setScreen(tester, size);
  await openApp(
    tester,
    language: language,
    route: AppRoute.discover,
    stories: sharer ?? FakeStorySharer(),
  );
  await goToPath(tester, '/recipe/shah-plov');
}

Finder _onCard(String text) => find.descendant(
  of: find.byType(RecipeStoryCard),
  matching: find.text(text),
);

void main() {
  testWidgets('the menu opens the card and Close goes back', (tester) async {
    await _openRecipe(tester);
    await tester.tap(buttonNamed('Daha çox'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resepti paylaş'));
    await tester.pumpAndSettle();

    expect(_onCard('Şah plov'), findsOneWidget);
    expect(_onCard('953 kkal · 26 q zülal'), findsOneWidget);
    expect(_onCard('Azərbaycan · 120 dəq · Orta'), findsOneWidget);
    expect(_onCard('Resepti Nush-da aç'), findsOneWidget);

    await tester.tap(buttonNamed('Bağla'));
    await tester.pumpAndSettle();
    expect(find.byType(RecipeShareScreen), findsNothing);
    expect(find.byType(RecipeDetailScreen), findsOneWidget);
  });

  testWidgets('Instagram gets the card as one picture', (tester) async {
    final sharer = FakeStorySharer();
    await _openRecipe(tester, sharer: sharer);
    await goToPath(tester, '/recipe/shah-plov/share');
    await tapAndShare(tester, 'Instagram Story');

    final picture = images.decodePng(sharer.picture!);
    expect((picture?.width, picture?.height), (1080, 1920));
    expect(sharer.sticker, isNull);
  });

  testWidgets('every recipe fits its card in every language', (tester) async {
    final ids = switch (await seededRecipeRepository().recipes()) {
      Ok(:final value) => [for (final recipe in value) recipe.id],
      Err(:final failure) => throw failure,
    };

    for (final language in ['az', 'ru', 'en']) {
      await _openRecipe(tester, language: language, size: const Size(360, 640));
      for (final id in ids) {
        await goToPath(tester, '/recipe/$id/share');
        expect(tester.takeException(), isNull, reason: '$language $id');
      }
      await tester.pumpWidget(const SizedBox());
    }
  });
}
