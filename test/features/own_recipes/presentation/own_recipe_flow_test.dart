import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/numbers_card.dart';
import 'package:mise/features/cooking/presentation/cook_mode_screen.dart';
import 'package:mise/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/presentation/screens/own_recipe_screen.dart';
import 'package:mise/features/own_recipes/presentation/screens/own_recipes_screen.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:mise/features/recipes/presentation/widgets/feedback_button.dart';

import '../../../app/open_app.dart';
import '../../food_ai/presentation/food_ai_test_helpers.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../example_own_recipe.dart';

/// Own recipes from the Profile row to the finished dish.
void main() {
  MemoryLocalStore phoneWith(List<OwnRecipe> recipes) {
    return MemoryLocalStore({
      StoreKey.ownRecipes: jsonEncode([
        for (final recipe in recipes) OwnRecipeDto.fromEntity(recipe),
      ]),
    });
  }

  Future<void> openList(
    WidgetTester tester, [
    List<OwnRecipe> recipes = const [],
  ]) async {
    setScreen(tester, const Size(390, 844));
    await openApp(tester, route: AppRoute.profile, store: phoneWith(recipes));
    await tapText(tester, 'Reseptlərim');
    expect(find.byType(OwnRecipesScreen), findsOneWidget);
  }

  Future<void> tapLabel(WidgetTester tester, String label) async {
    await tester.tap(find.bySemanticsLabel(label).last);
    await tester.pumpAndSettle();
  }

  String toastTitle(WidgetTester tester) {
    return tester.widget<AppToast>(find.byType(AppToast)).title;
  }

  Future<void> addOats(WidgetTester tester) async {
    await tapText(tester, 'İnqrediyent əlavə et');
    await tester.enterText(find.byType(TextField).last, 'yulaf');
    await tester.pumpAndSettle();
    await tapText(tester, 'Yulaf ləpəsi (quru)');
    await tapText(tester, 'Hazırdır');
  }

  testWidgets('a recipe is written, saved and opened', (tester) async {
    await openList(tester);
    await tapText(tester, 'Yeni resept');

    await tester.enterText(find.byType(TextField).first, 'Sadə yulaf');
    await tester.pumpAndSettle();
    await tapText(tester, 'Yadda saxla');
    expect(find.textContaining('ən azı bir inqrediyent'), findsOneWidget);

    await addOats(tester);
    // 379 kcal in 100 g, for two servings.
    expect(find.text('Hamısı 379 kkal'), findsOneWidget);
    final card = tester.widget<NumbersCard>(find.byType(NumbersCard));
    expect(card.nutrition.calories, closeTo(189.5, 0.1));

    await tapText(tester, 'Addım əlavə et');
    await tester.enterText(find.byType(TextField).last, 'Suda bişir.');
    await tapLabel(tester, 'Vaxtı artır');
    await tapText(tester, 'Hazırdır');
    expect(find.text('Suda bişir.'), findsOneWidget);
    expect(find.text('1 dəq'), findsOneWidget);
    expect(find.textContaining('ən azı bir inqrediyent'), findsNothing);

    await tapText(tester, 'Yadda saxla');
    expect(find.byType(OwnRecipeScreen), findsNothing);
    expect(find.text('Qaralama'), findsNothing);

    await tapText(tester, 'Sadə yulaf');
    expect(find.byType(RecipeDetailScreen), findsOneWidget);
  });

  testWidgets('leaving an unfinished recipe keeps it as a draft', (
    tester,
  ) async {
    await openList(tester);
    await tapText(tester, 'Yeni resept');
    await tester.enterText(find.byType(TextField).first, 'Qutab');
    await tester.pump();
    await tapLabel(tester, 'Geri');

    expect(toastTitle(tester), 'Qaralama saxlandı');
    expect(find.text('Qaralama'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    await tapText(tester, 'Qutab');
    expect(find.byType(OwnRecipeScreen), findsOneWidget);
    await tapText(tester, 'Resepti sil');
    await tapText(tester, 'Resepti sil');
    expect(find.text('Qutab'), findsNothing);
  });

  testWidgets('leaving an empty form keeps nothing', (tester) async {
    await openList(tester);
    await tapText(tester, 'Yeni resept');
    await tapLabel(tester, 'Geri');

    expect(find.byType(OwnRecipesScreen), findsOneWidget);
    expect(find.text('Qaralama'), findsNothing);
  });

  testWidgets('leaving a changed finished recipe asks first', (tester) async {
    await openList(tester, [ownPorridge]);
    await tapText(tester, 'Bananlı yulaf');
    await tapLabel(tester, 'Resepti dəyiş');
    await tester.enterText(find.byType(TextField).first, 'Başqa ad');
    await tester.pump();

    // The phone's own back button asks too.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tapText(tester, 'Davam et');
    expect(find.byType(OwnRecipeScreen), findsOneWidget);

    await tapLabel(tester, 'Geri');
    await tapText(tester, 'Saxlamadan çıx');
    expect(find.byType(RecipeDetailScreen), findsOneWidget);
    expect(find.text('Başqa ad'), findsNothing);
  });

  testWidgets('deleting from the form leaves Recipe detail too', (
    tester,
  ) async {
    await openList(tester, [ownPorridge]);
    await tapText(tester, 'Bananlı yulaf');
    expect(find.bySemanticsLabel('Resepti paylaş'), findsNothing);
    expect(find.byType(FeedbackButton), findsNothing);
    await tapLabel(tester, 'Resepti dəyiş');
    await tapText(tester, 'Resepti sil');
    await tapText(tester, 'Resepti sil');

    expect(find.byType(OwnRecipesScreen), findsOneWidget);
    expect(find.text('Bananlı yulaf'), findsNothing);
  });

  testWidgets('an own recipe is cooked like any other', (tester) async {
    await openList(tester, [ownPorridge]);
    await reopenRecipe(tester, id: ownPorridge.recipeId);
    await tapText(tester, 'Necə bişirilir');

    expect(find.byType(CookModeScreen), findsOneWidget);
    expect(find.text('Yulafı suda bişir.'), findsOneWidget);
  });

  testWidgets('steps change places by the handle', (tester) async {
    await openList(tester, [ownPorridge]);
    await reopenRecipe(tester, id: ownPorridge.recipeId);
    await tapLabel(tester, 'Resepti dəyiş');
    final handle = find.bySemanticsLabel('Addımın yerini dəyiş').first;
    await tester.ensureVisible(handle);
    await tester.pumpAndSettle();
    final drag = await tester.startGesture(tester.getCenter(handle));
    for (var move = 0; move < 10; move++) {
      await drag.moveBy(const Offset(0, 12));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await drag.up();
    await tester.pumpAndSettle();

    final first = tester.getTopLeft(find.text('Yulafı suda bişir.'));
    final second = tester.getTopLeft(find.textContaining('Bananı doğrayıb'));
    expect(second.dy, lessThan(first.dy));
  });

  testWidgets('a photo is picked, and one that fails is named', (tester) async {
    setScreen(tester, const Size(390, 844));
    final photo = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNgYGD4DwABBAEA'
      'fbLI3wAAAABJRU5ErkJggg==',
    );
    Result<Uint8List?> answer = const Err(DataFailure('no camera'));
    await openApp(
      tester,
      route: AppRoute.ownRecipe,
      pickOwnPhoto: (_) async => answer,
    );
    await tapText(tester, 'Şəkil əlavə et');
    await tapText(tester, 'Şəkil çək');
    expect(toastTitle(tester), 'Şəkil açılmadı');
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    answer = Ok(photo);
    await tapText(tester, 'Şəkil əlavə et');
    await tapText(tester, 'Qalereyadan seç');
    expect(find.text('Dəyiş'), findsOneWidget);
  });
}
