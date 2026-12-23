import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/utils/text_sharer.dart';
import 'package:nush/features/community/presentation/screens/family_screen.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../app/fake_account_repository.dart';
import '../../../app/fake_community_repository.dart';
import '../../../app/fake_family_repository.dart';
import '../../../app/open_app.dart';
import '../../own_recipes/example_own_recipe.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../example_community.dart';

/// Starting a family, joining one, its recipes and leaving.
void main() {
  Future<void> open(
    WidgetTester tester,
    AppRoute route,
    FakeFamilyRepository family, {
    List<OwnRecipe> own = const [],
    TextSharer? shareText,
  }) async {
    setScreen(tester, const Size(390, 844));
    await openApp(
      tester,
      route: route,
      clock: () => exampleNoon,
      family: family,
      shareText: shareText,
      community: FakeCommunityRepository(
        profiles: [leyla],
        posts: [leylasDolma],
      )..followed.add(leyla.id),
      features: {Feature.community},
      store: MemoryLocalStore({
        StoreKey.ownRecipes: jsonEncode([
          for (final recipe in own) OwnRecipeDto.fromEntity(recipe),
        ]),
      }),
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

  testWidgets('a family is started from Profile', (tester) async {
    final server = FakeFamilyRepository();
    await open(tester, AppRoute.profile, server);
    await tapText(tester, 'Ailə');
    expect(find.byType(FamilyScreen), findsOneWidget);

    await tapText(tester, 'Ailə qur');
    expect(find.text('Ailəyə ad ver.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Nənəgil');
    await tapText(tester, 'Ailə qur');
    expect(server.family?.name, 'Nənəgil');
    expect(find.textContaining('Nənəgil'), findsOneWidget);
  });

  testWidgets('a typed code asks and joins', (tester) async {
    final server = FakeFamilyRepository(invitedTo: leylasFamily);
    await open(tester, AppRoute.family, server);

    await tester.enterText(find.byType(TextField).last, 'K3X9 M2PQ7R');
    await tapText(tester, 'Qoşul');
    expect(find.textContaining('Dəvət edən: @leyla'), findsOneWidget);
    await tapText(tester, 'Qoşul');

    expect(server.family, leylasFamily);
    expect(find.text('Sən'), findsOneWidget);
    expect(find.text('Nənəmin dolması'), findsOneWidget);
  });

  testWidgets('a wrong code is said', (tester) async {
    await open(tester, AppRoute.family, FakeFamilyRepository());

    await tester.enterText(find.byType(TextField).last, 'aaaaaaaaaa');
    await tapText(tester, 'Qoşul');

    expect(find.textContaining('Bu kod işləmir'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a member leaves the family', (tester) async {
    final server = FakeFamilyRepository(family: leylasFamily);
    await open(tester, AppRoute.family, server);
    // Only the owner may invite.
    expect(find.text('Ailəni dəvət et'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Ailədən çıx'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Ailədən çıx');

    expect(server.family, isNull);
    expect(find.text('Ailə qur'), findsOneWidget);
  });

  testWidgets('the owner sends the code', (tester) async {
    String? sent;
    final server = FakeFamilyRepository(
      family: leylasFamily.copyWith(
        members: [leylasFamily.members.last.copyWith(isOwner: true)],
      ),
    );
    await open(
      tester,
      AppRoute.family,
      server,
      shareText: (text, {origin}) async {
        sent = text;

        return true;
      },
    );

    await tapText(tester, 'Ailəni dəvət et');

    expect(sent, contains(server.code));
  });

  testWidgets('a recipe is shared with the family only', (tester) async {
    final server = FakeFamilyRepository(family: leylasFamily);
    await open(tester, AppRoute.ownRecipes, server, own: [ownDraft]);

    await tapText(tester, 'Nənəmin qutabı');
    await tapText(tester, 'Ailə');

    expect(find.text('Yalnız ailənin üzvləri görür.'), findsOneWidget);
  });

  testWidgets('without a family, Family opens the page to start one', (
    tester,
  ) async {
    final server = FakeFamilyRepository();
    await open(tester, AppRoute.ownRecipes, server, own: [ownDraft]);

    await tapText(tester, 'Nənəmin qutabı');
    await tapText(tester, 'Ailə');

    expect(find.byType(FamilyScreen), findsOneWidget);
  });
}
