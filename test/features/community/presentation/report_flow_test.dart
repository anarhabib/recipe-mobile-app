import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/hidden_reason.dart';
import 'package:nush/features/community/domain/entities/report_reason.dart';
import 'package:nush/features/community/presentation/screens/author_screen.dart';
import 'package:nush/features/community/presentation/widgets/report_sheet.dart';
import 'package:nush/features/own_recipes/data/dtos/own_recipe_dto.dart';
import 'package:nush/features/own_recipes/data/food_check.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/presentation/screens/own_recipe_screen.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_photo_field.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../app/fake_account_repository.dart';
import '../../../app/fake_community_repository.dart';
import '../../../app/open_app.dart';
import '../../own_recipes/example_own_recipe.dart';
import '../../recipes/presentation/screens/discover_test_helpers.dart'
    show pickChip;
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../example_community.dart';

final Uint8List _photo = images.encodeJpg(images.Image(width: 2, height: 2));

/// Reporting, what is hidden, and photos without food.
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
    PhotoLabeler? labelPhoto,
  }) async {
    setScreen(tester, const Size(390, 844));
    await openApp(
      tester,
      route: route,
      clock: () => exampleNoon,
      community: server,
      features: {Feature.community},
      labelPhoto: labelPhoto,
      pickOwnPhoto: (_) async => Ok(_photo),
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

  testWidgets('a reported recipe disappears for the user', (tester) async {
    server.followed.add('leyla-id');
    await open(tester, AppRoute.discover);
    await pickChip(tester, 'Dostlardan');
    await tapText(tester, 'Leylanın yulafı');
    await tester.tap(find.bySemanticsLabel('Daha çox').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'Şikayət et');
    await tapText(tester, 'Oğurlanmış şəkil');
    await tapText(tester, 'Göndər');

    final report = server.reports.single;
    expect(report.authorId, 'leyla-id');
    expect(report.recipeId, leylasPorridge.recipe.id);
    expect(report.reason, ReportReason.stolenPhoto);
    expect(find.byType(AppToast), findsOneWidget);
    expect(find.text('Leylanın yulafı'), findsNothing);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a report that did not arrive stays open', (tester) async {
    server.followed.add('leyla-id');
    await open(tester, AppRoute.friends);
    await tapText(tester, 'Leyla Məmmədova');
    await tester.tap(find.bySemanticsLabel('Daha çox'));
    await tester.pumpAndSettle();
    await tapText(tester, 'Şikayət et');
    // A profile doesn't have to show food.
    expect(find.text('Yemək deyil'), findsNothing);

    server.failure = const NetworkFailure();
    await tapText(tester, 'Spam və ya reklam');
    await tapText(tester, 'Göndər');
    expect(find.byType(ReportSheet), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));

    server.failure = null;
    await tapText(tester, 'Göndər');
    expect(server.blocked, {'leyla-id'});
    expect(find.byType(AuthorScreen), findsNothing);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a word that is not allowed is named on the sheet', (
    tester,
  ) async {
    server.profiles = [
      const AuthorProfile(id: 'anna-id', handle: 'anna'),
      ...server.profiles,
    ];
    await open(tester, AppRoute.friends);
    await tapText(tester, 'Profilim');
    await tester.tap(find.bySemanticsLabel('Profili dəyiş'));
    await tester.pumpAndSettle();
    server.failure = const BadWordsFailure();
    await tapText(tester, 'Yadda saxla');

    expect(find.textContaining('uyğunsuz söz var'), findsOneWidget);
    expect(find.byType(AppToast), findsNothing);
  });

  testWidgets('the author reads why others do not see a recipe', (
    tester,
  ) async {
    server.hidden = {'porridge': HiddenReason.reports};
    await open(tester, AppRoute.ownRecipes, own: [leylasPorridge.recipe]);

    expect(find.text('Gizlədilib: şikayətlərə baxırıq'), findsOneWidget);
    expect(find.text('Bunları yalnız sən görürsən'), findsOneWidget);
  });

  group('a photo without food', () {
    Future<void> share(WidgetTester tester, Map<String, double>? labels) async {
      await open(
        tester,
        AppRoute.ownRecipes,
        own: [ownPorridge],
        labelPhoto: (_) async => labels,
      );
      await tapText(tester, 'Bananlı yulaf');
      await tester.tap(find.bySemanticsLabel('Resepti dəyiş').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(OwnRecipePhotoField));
      await tester.pumpAndSettle();
      await tapText(tester, 'Qalereyadan seç');
      await tapText(tester, 'İzləyicilər');
      await tapText(tester, 'Yadda saxla');
    }

    final noFood = find.textContaining('Şəkildə yemək görünmür');

    testWidgets('is only for the user', (tester) async {
      await share(tester, {'Car': 0.9, 'Food': 0.1});
      expect(noFood, findsOneWidget);

      await tapText(tester, 'Yalnız mən');
      expect(noFood, findsNothing);
      await tapText(tester, 'Yadda saxla');
      expect(find.byType(OwnRecipeScreen), findsNothing);
    });

    testWidgets('passes when the phone cannot look', (tester) async {
      await share(tester, null);
      expect(find.byType(OwnRecipeScreen), findsNothing);
    });
  });
}
