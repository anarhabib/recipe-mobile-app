import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/features/community/presentation/screens/author_screen.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';

import '../features/community/example_community.dart';
import '../features/recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../features/stories/fake_story_sharer.dart';
import '../features/stories/presentation/share_test_helpers.dart';
import 'fake_account_repository.dart';
import 'open_app.dart';

void main() {
  testWidgets('a recipe link opens the recipe above the open tab', (
    tester,
  ) async {
    usePhone(tester);
    final links = StreamController<Uri>();
    addTearDown(links.close);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.diary,
      links: () => links.stream,
    );

    links.add(Uri.parse('nush://r/shah-plov'));
    await tester.pumpAndSettle();

    expect(find.byType(RecipeDetailScreen), findsOneWidget);
    expect(find.text('Şah plov'), findsWidgets);
  });

  testWidgets('an invitation asks for an account first', (tester) async {
    usePhone(tester);
    final links = StreamController<Uri>();
    addTearDown(links.close);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.discover,
      links: () => links.stream,
    );

    links.add(Uri.parse('nush://i/leyla'));
    await tester.pumpAndSettle();

    expect(find.byType(AuthorScreen), findsOneWidget);
    expect(find.textContaining('@leyla', findRichText: true), findsWidgets);
  });

  testWidgets('a card that goes to Instagram copies the link', (tester) async {
    final copied = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') copied.add(call.arguments);

        return null;
      },
    );
    usePhone(tester);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.discover,
      stories: FakeStorySharer(),
      features: {Feature.webLinks},
    );
    await goToPath(tester, '/recipe/shah-plov/share');

    await tapAndShare(tester, 'Instagram Story');

    expect(copied.single, {'text': 'https://nush-app.pages.dev/r/shah-plov'});
  });

  testWidgets('the link can be sent on its own', (tester) async {
    final shared = <String>[];
    usePhone(tester);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.discover,
      stories: FakeStorySharer(),
      features: {Feature.webLinks},
      shareText: (text, {origin}) async {
        shared.add(text);

        return true;
      },
    );
    await goToPath(tester, '/recipe/shah-plov/share');

    await tester.tap(find.text('Linki göndər'));
    await tester.pumpAndSettle();

    expect(shared.single, 'Şah plov: https://nush-app.pages.dev/r/shah-plov');
  });

  testWidgets('without the website there is no link', (tester) async {
    usePhone(tester);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.discover,
      stories: FakeStorySharer(),
    );
    await goToPath(tester, '/recipe/shah-plov/share');

    expect(find.text('Linki göndər'), findsNothing);
  });

  testWidgets('Friends sends the invitation link', (tester) async {
    final shared = <String>[];
    usePhone(tester);
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.friends,
      accounts: FakeAccountRepository(
        user: anna,
        profile: const UserProfile(id: 'anna-id', handle: 'anna'),
      ),
      features: {Feature.community, Feature.webLinks},
      shareText: (text, {origin}) async {
        shared.add(text);

        return true;
      },
    );

    await tester.tap(find.text('Dostunu dəvət et'));
    await tester.pumpAndSettle();

    expect(shared.single, contains('https://nush-app.pages.dev/i/anna'));
  });

  testWidgets('Profile opens the privacy policy in its language', (
    tester,
  ) async {
    final opened = <Uri>[];
    usePhone(tester);
    await openApp(
      tester,
      language: 'ru',
      route: AppRoute.profile,
      features: {Feature.webLinks},
      openLink: (link) async {
        opened.add(link);

        return true;
      },
    );

    await tester.ensureVisible(find.text('Конфиденциальность'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Конфиденциальность'));
    await tester.pumpAndSettle();

    expect(opened.single.toString(), 'https://nush-app.pages.dev/privacy?l=ru');
  });
}
