import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/community/presentation/screens/author_screen.dart';
import 'package:nush/features/community/presentation/screens/friends_screen.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../app/fake_account_repository.dart';
import '../../../app/fake_community_repository.dart';
import '../../../app/open_app.dart';
import '../../own_recipes/example_own_recipe.dart';
import '../../recipes/presentation/screens/discover_test_helpers.dart'
    show pickChip;
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../example_community.dart';

/// Finding friends, their recipes, and sharing one's own.
void main() {
  late FakeCommunityRepository server;

  setUp(() {
    server = FakeCommunityRepository(
      profiles: [leyla, murad],
      posts: [leylasPorridge],
    );
  });

  Future<void> open(
    WidgetTester tester,
    AppRoute route, {
    bool isSignedIn = true,
    List<OwnRecipe> own = const [],
  }) async {
    setScreen(tester, const Size(390, 844));
    await openApp(
      tester,
      route: route,
      clock: () => exampleNoon,
      community: server,
      features: {Feature.community},
      store: MemoryLocalStore({
        StoreKey.ownRecipes: jsonEncode([
          for (final recipe in own) OwnRecipeDto.fromEntity(recipe),
        ]),
      }),
      accounts: isSignedIn
          ? FakeAccountRepository(
              user: anna,
              profile: const UserProfile(id: 'anna-id', handle: 'anna'),
            )
          : null,
    );
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
  }

  testWidgets('a friend is found, followed, and their recipe is on Discover', (
    tester,
  ) async {
    await open(tester, AppRoute.profile);
    await tapText(tester, 'Dostlar');
    expect(find.byType(FriendsScreen), findsOneWidget);

    await search(tester, '@Ley');
    expect(find.text('Leyla Məmmədova'), findsOneWidget);
    await tapText(tester, 'İzlə');
    expect(server.followed, {'leyla-id'});
    expect(find.text('İzləyirsən'), findsOneWidget);

    goTo(tester, AppRoute.discover);
    await tester.pumpAndSettle();
    await pickChip(tester, 'Dostlardan');
    expect(find.text('Leylanın yulafı'), findsOneWidget);
    expect(find.text('@leyla · 2 saat əvvəl'), findsOneWidget);

    await tapText(tester, 'Leylanın yulafı');
    await tester.tap(find.text('@leyla · 2 saat əvvəl').last);
    await tester.pumpAndSettle();
    expect(find.byType(AuthorScreen), findsOneWidget);
    expect(find.text('Nənəmin reseptlərini bişirirəm.'), findsOneWidget);
  });

  testWidgets('without an account the page asks for one', (tester) async {
    await open(tester, AppRoute.friends, isSignedIn: false);

    expect(find.byType(TextField), findsNothing);
    expect(find.text('Daxil ol'), findsOneWidget);
  });

  testWidgets('somebody blocked is gone and can be unblocked', (tester) async {
    server.followed.add('leyla-id');
    await open(tester, AppRoute.friends);
    await tapText(tester, 'Leyla Məmmədova');
    await tester.tap(find.bySemanticsLabel('Daha çox'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Blokla');

    expect(server.blocked, {'leyla-id'});
    expect(find.byType(AuthorScreen), findsNothing);
    expect(find.text('Leyla Məmmədova'), findsNothing);

    await tapText(tester, 'Blokladıqların');
    await tapText(tester, 'Blokdan çıxar');
    expect(server.blocked, isEmpty);
    // The toast's timer ends.
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('without internet the button goes back and a toast says so', (
    tester,
  ) async {
    await open(tester, AppRoute.friends);
    await search(tester, 'murad');
    server.failure = const NetworkFailure();
    await tapText(tester, 'İzlə');

    expect(find.text('İzlə'), findsOneWidget);
    expect(find.byType(AppToast), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a recipe for followers needs a photo', (tester) async {
    await open(tester, AppRoute.ownRecipes, own: [ownDraft]);
    expect(find.text('Bunları yalnız sən görürsən'), findsOneWidget);

    await tapText(tester, 'Nənəmin qutabı');
    await tapText(tester, 'İzləyicilər');
    expect(find.textContaining('Səni izləyən hər kəs görür'), findsOneWidget);
  });

  testWidgets('a finished recipe without a photo is not shared', (
    tester,
  ) async {
    await open(tester, AppRoute.ownRecipes, own: [ownPorridge]);
    await tapText(tester, 'Bananlı yulaf');
    await tester.tap(find.bySemanticsLabel('Resepti dəyiş').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'İzləyicilər');
    await tapText(tester, 'Yadda saxla');

    expect(find.textContaining('yeməyin şəklini əlavə et'), findsOneWidget);
  });
}
