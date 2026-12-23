import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:nush/features/cooked/presentation/screens/cooks_screen.dart';
import 'package:nush/features/cooked/presentation/widgets/add_cooked_button.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_tile.dart';
import 'package:nush/features/cooked/presentation/widgets/share_cooked_sheet.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../app/fake_account_repository.dart';
import '../../../app/fake_community_repository.dart';
import '../../../app/fake_cooked_repository.dart';
import '../../../app/open_app.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../../stories/presentation/share_test_helpers.dart';

final Uint8List _photo = images.encodeJpg(images.Image(width: 2, height: 2));

final _leylas = CookedPost(
  id: 7,
  userId: 'leyla-id',
  handle: 'leyla',
  photo: 'abc.jpg',
  cookedAt: DateTime.utc(2026, 12, 23, 10),
);

/// The strip on a recipe, sharing a photo and the page with all of them.
void main() {
  late FakeCookedRepository server;
  late FakeCommunityRepository community;

  setUp(() {
    server = FakeCookedRepository(
      cooks: {
        'shah-plov': RecipeCooks(count: 14, posts: [_leylas]),
      },
    );
    community = FakeCommunityRepository();
  });

  Future<void> open(
    WidgetTester tester, {
    bool isSignedIn = true,
    Map<String, double>? labels,
    String path = '/recipe/shah-plov',
    String language = 'az',
  }) async {
    setScreen(tester, const Size(390, 844));
    await openApp(
      tester,
      language: language,
      route: AppRoute.discover,
      clock: () => DateTime.utc(2026, 12, 23, 12),
      community: community,
      cooked: server,
      features: {Feature.community},
      labelPhoto: (_) async => labels,
      pickOwnPhoto: (_) async => Ok(_photo),
      accounts: isSignedIn
          ? FakeAccountRepository(
              user: anna,
              profile: const UserProfile(id: 'anna-id', handle: 'anna'),
            )
          : null,
    );
    await goToPath(tester, path);
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder.last);
    await tester.pumpAndSettle();
    await tester.tap(finder.last);
    await tester.pumpAndSettle();
  }

  testWidgets('a recipe says how many cooked it', (tester) async {
    await open(tester);

    expect(find.text('14 nəfər bişirib'), findsOneWidget);
    expect(find.byType(CookedTile), findsOneWidget);
    expect(find.byType(AddCookedButton), findsOneWidget);
  });

  testWidgets('a shared photo joins the strip', (tester) async {
    await open(tester);
    await tapOn(tester, find.byType(AddCookedButton));
    await tapOn(tester, find.text('Qalereyadan seç'));
    expect(find.byType(ShareCookedSheet), findsOneWidget);
    await tapOn(tester, find.text('Nush-da paylaş').last);

    expect(server.shared.single.$1, 'shah-plov');
    expect(find.text('15 nəfər bişirib'), findsOneWidget);
    expect(find.byType(CookedTile), findsNWidgets(2));
    expect(find.byType(AddCookedButton), findsNothing);
    expect(find.byType(AppToast), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a photo without food is not sent', (tester) async {
    await open(tester, labels: {'Car': 0.9});
    await tapOn(tester, find.byType(AddCookedButton));
    await tapOn(tester, find.text('Qalereyadan seç'));
    await tapOn(tester, find.text('Nush-da paylaş').last);

    expect(server.shared, isEmpty);
    expect(find.textContaining('Şəkildə yemək görünmür'), findsOneWidget);
  });

  testWidgets('a failed upload keeps the sheet', (tester) async {
    await open(tester);
    await tapOn(tester, find.byType(AddCookedButton));
    await tapOn(tester, find.text('Qalereyadan seç'));
    server.failure = const NetworkFailure();
    await tapOn(tester, find.text('Nush-da paylaş').last);

    expect(find.byType(ShareCookedSheet), findsOneWidget);
    expect(find.textContaining('Alınmadı'), findsOneWidget);
  });

  testWidgets('without an account it asks for one first', (tester) async {
    await open(tester, isSignedIn: false);
    await tapOn(tester, find.byType(AddCookedButton));

    expect(find.text('Hesabın lazımdır'), findsOneWidget);
    expect(find.byType(ShareCookedSheet), findsNothing);
  });

  testWidgets('somebody else can be reported', (tester) async {
    await open(tester);
    await tapOn(tester, find.byType(CookedTile));
    expect(find.byType(CooksScreen), findsOneWidget);
    expect(find.textContaining('izlədiyin'), findsOneWidget);

    await tapOn(tester, find.bySemanticsLabel('Şikayət et'));
    await tapOn(tester, find.text('Yemək deyil'));
    await tapOn(tester, find.text('Göndər'));

    final report = community.reports.single;
    expect(report.authorId, 'leyla-id');
    expect(report.recipeId, 'cooked:7');
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('the own photo can be removed', (tester) async {
    server.cooks = {
      'shah-plov': RecipeCooks(
        count: 1,
        posts: [_leylas.copyWith(isMine: true, userId: 'anna-id')],
      ),
    };
    await open(tester, path: '/recipe/shah-plov/cooks');
    await tapOn(tester, find.bySemanticsLabel('Daha çox'));
    await tapOn(tester, find.text('Şəkli sil'));

    expect(server.cooks['shah-plov']!.posts, isEmpty);
    expect(find.text('Bunu bişirmisən?'), findsOneWidget);
  });

  testWidgets('after cooking the photo can be shared', (tester) async {
    await open(tester, path: '/recipe/shah-plov/cooked', language: 'en');
    await tapOn(tester, find.text('Share on Nush'));
    await tapOn(tester, find.text('Choose from the gallery'));
    await tapOn(tester, find.text('Share on Nush').last);

    expect(server.shared.single.$1, 'shah-plov');
    expect(find.text('Shared on Nush'), findsWidgets);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('fits in every language', (tester) async {
    for (final language in ['az', 'ru', 'en']) {
      for (final path in [
        '/recipe/shah-plov',
        '/recipe/shah-plov/cooks',
        '/recipe/shah-plov/cooked',
      ]) {
        await open(tester, path: path, language: language);
        expect(tester.takeException(), isNull, reason: '$language $path');
        await tester.pumpWidget(const SizedBox());
      }
    }
  });
}
