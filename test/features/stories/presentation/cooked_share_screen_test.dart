import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:mise/features/stories/presentation/screens/cooked_share_screen.dart';
import 'package:mise/features/stories/presentation/widgets/cooked_story_card.dart';

import '../../../app/open_app.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../fake_story_sharer.dart';

Future<void> _openShare(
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
    clock: () => DateTime(2026, 12, 18, 20),
    stories: sharer ?? FakeStorySharer(),
  );
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .go('/recipe/shah-plov/cooked');
  await tester.pumpAndSettle();
}

/// Making a picture takes real time, which a test's clock doesn't give.
Future<void> _share(WidgetTester tester, String label) async {
  await tester.runAsync(() async {
    await tester.tap(find.text(label));
    await Future<void>.delayed(const Duration(seconds: 1));
  });
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  testWidgets('the card has the real dish, date and numbers', (tester) async {
    await _openShare(tester);

    Finder onCard(String text) => find.descendant(
      of: find.byType(CookedStoryCard),
      matching: find.textContaining(text, findRichText: true),
    );

    expect(onCard('Şah plov'), findsOneWidget);
    expect(onCard('18 dekabr'), findsOneWidget);
    expect(onCard('953'), findsOneWidget);
    expect(onCard('26 q'), findsOneWidget);
    expect(find.text('Bitdi · 6 addım'), findsOneWidget);
  });

  testWidgets('Instagram gets a 1080 × 1920 picture', (tester) async {
    final sharer = FakeStorySharer();
    await _openShare(tester, sharer: sharer);
    await _share(tester, 'Instagram Story');

    expect(sharer.calls, ['instagram']);
    final picture = images.decodePng(sharer.picture!);
    expect((picture?.width, picture?.height), (1080, 1920));
  });

  testWidgets('without Instagram the share sheet opens', (tester) async {
    final sharer = FakeStorySharer(hasInstagram: false);
    await _openShare(tester, sharer: sharer);
    await _share(tester, 'Instagram Story');

    expect(sharer.calls, ['instagram', 'other']);
  });

  testWidgets('saving says whether it worked', (tester) async {
    for (final (canSave, title) in [
      (true, 'Şəkil saxlandı'),
      (false, 'Alınmadı'),
    ]) {
      await _openShare(tester, sharer: FakeStorySharer(canSave: canSave));
      await _share(tester, 'Şəkli saxla');

      expect(tester.widget<AppToast>(find.byType(AppToast)).title, title);
      await tester.pumpAndSettle(const Duration(seconds: 1));
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('Close goes to the diary', (tester) async {
    await _openShare(tester);
    await tester.tap(buttonNamed('Bağla'));
    await tester.pumpAndSettle();

    expect(find.byType(CookedShareScreen), findsNothing);
    expect(find.byType(DiaryScreen), findsOneWidget);
  });

  testWidgets('fits in every language on small and big phones', (tester) async {
    for (final size in const [Size(360, 640), Size(430, 932)]) {
      for (final language in ['az', 'ru', 'en']) {
        await _openShare(tester, language: language, size: size);
        expect(tester.takeException(), isNull, reason: '$language $size');
        await tester.pumpWidget(const SizedBox());
      }
    }
  });
}
