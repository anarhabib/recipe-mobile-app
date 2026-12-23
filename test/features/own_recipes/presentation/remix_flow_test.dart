import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/community/data/dtos/friend_recipe_dto.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/presentation/screens/author_screen.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/domain/entities/remix_source.dart';
import 'package:nush/features/own_recipes/presentation/screens/own_recipe_screen.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';
import 'package:nush/features/recipes/presentation/screens/recipe_detail_screen.dart';

import '../../../app/fake_account_repository.dart';
import '../../../app/fake_community_repository.dart';
import '../../../app/open_app.dart';
import '../../community/example_community.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

/// Making a remix from the ⋯ menu, and whose recipe it was.
void main() {
  late MemoryLocalStore store;

  Future<void> open(WidgetTester tester, {FriendRecipe? post}) async {
    setScreen(tester, const Size(390, 844));
    final shared = post ?? leylasPorridge;
    store = MemoryLocalStore({
      StoreKey.friendRecipes: jsonEncode([FriendRecipeDto.fromEntity(shared)]),
    });
    await openApp(
      tester,
      route: AppRoute.discover,
      clock: () => exampleNoon,
      community: FakeCommunityRepository(profiles: [leyla], posts: [shared])
        ..followed.add(leyla.id),
      features: {Feature.community},
      store: store,
      accounts: FakeAccountRepository(
        user: anna,
        profile: const UserProfile(id: 'anna-id', handle: 'anna'),
      ),
    );
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  Future<void> startRemix(WidgetTester tester, String recipeId) async {
    await reopenRecipe(tester, id: recipeId);
    await tester.tap(find.bySemanticsLabel('Daha çox').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'Remiks et');
    expect(find.byType(OwnRecipeScreen), findsOneWidget);
  }

  List<OwnRecipe> saved() {
    final json = jsonDecode(store.read(StoreKey.ownRecipes) ?? '[]') as List;

    return [
      for (final item in json.cast<Map<String, Object?>>())
        OwnRecipeDto.fromJson(item).toEntity(),
    ];
  }

  testWidgets("a friend's recipe is changed and saved with their name", (
    tester,
  ) async {
    await open(tester);
    await startRemix(tester, leylasPorridge.recipeId);
    expect(find.text('Remiks: @leyla'), findsOneWidget);
    // The photo is Leyla's.
    expect(find.text('Şəkil əlavə et'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Mənim yulafım');
    await tester.pumpAndSettle();
    await tapText(tester, 'Yadda saxla');

    final remix = saved().single;
    expect(remix.name, 'Mənim yulafım');
    expect(remix.lines, leylasPorridge.recipe.lines);
    expect(remix.steps, leylasPorridge.recipe.steps);
    expect(remix.isShared, isFalse);
    expect(find.byType(AppToast), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));

    await reopenRecipe(tester, id: remix.recipeId);
    await tapText(tester, 'Remiks: @leyla');
    expect(find.byType(AuthorScreen), findsOneWidget);
  });

  testWidgets('one of our recipes can be remixed too', (tester) async {
    await open(tester);
    await startRemix(tester, 'shah-plov');
    expect(find.text('Nush reseptinin remiksi'), findsOneWidget);
    await tapText(tester, 'Yadda saxla');
    await tester.pump(const Duration(seconds: 5));

    final remix = saved().single;
    expect(remix.isComplete, isTrue);
    await reopenRecipe(tester, id: remix.recipeId);
    await tapText(tester, 'Nush reseptinin remiksi');
    final detail = find.byType(RecipeDetailScreen).last;
    expect(tester.widget<RecipeDetailScreen>(detail).recipeId, 'shah-plov');
  });

  testWidgets('leaving asks only when something was changed', (tester) async {
    await open(tester);
    await startRemix(tester, leylasPorridge.recipeId);
    await tester.tap(find.bySemanticsLabel('Geri').last);
    await tester.pumpAndSettle();
    expect(find.byType(OwnRecipeScreen), findsNothing);

    await startRemix(tester, leylasPorridge.recipeId);
    await tester.enterText(find.byType(TextField).first, 'Başqa ad');
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Geri').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'Saxlamadan çıx');
    expect(find.byType(OwnRecipeScreen), findsNothing);
    expect(saved(), isEmpty);
  });

  testWidgets("a friend's remix says so, also without a name", (tester) async {
    final remix = leylasPorridge.copyWith(
      recipe: leylasPorridge.recipe.copyWith(
        remixOf: const RemixSource(recipeId: 'by:'),
      ),
    );
    await open(tester, post: remix);
    await reopenRecipe(tester, id: remix.recipeId);

    expect(find.text('Başqa reseptin remiksi'), findsOneWidget);
  });
}
