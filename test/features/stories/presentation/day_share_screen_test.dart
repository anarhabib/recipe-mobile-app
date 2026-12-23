import 'package:flutter/widgets.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as images;
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/widgets/progress_ring.dart';
import 'package:nush/features/nutrition/presentation/screens/diary_screen.dart';
import 'package:nush/features/stories/presentation/screens/day_share_screen.dart';
import 'package:nush/features/stories/presentation/widgets/day_story_card.dart';

import '../../../app/open_app.dart';
import '../../nutrition/example_week.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../fake_story_sharer.dart';
import 'share_test_helpers.dart';

/// The Diary on a Friday with three meals.
Future<void> _openDiary(
  WidgetTester tester, {
  FakeStorySharer? sharer,
  String language = 'az',
  Size size = const Size(390, 844),
  bool isEmpty = false,
}) async {
  setScreen(tester, size);
  await openApp(
    tester,
    language: language,
    route: AppRoute.diary,
    clock: () => DateTime(2026, 12, 18, 20),
    mealLogs: isEmpty ? null : ExampleWeek(today: DateTime(2026, 12, 18)),
    stories: sharer ?? FakeStorySharer(),
  );
}

Finder _onCard(String text) => find.descendant(
  of: find.byType(DayStoryCard),
  matching: find.textContaining(text, findRichText: true),
);

void main() {
  testWidgets('the ring card opens the card of the day', (tester) async {
    await _openDiary(tester);
    await tester.tap(find.text('Nəticəni paylaş'));
    await tester.pumpAndSettle();

    expect(_onCard('18 dekabr, cümə'), findsOneWidget);
    expect(_onCard('Bu gün'), findsOneWidget);
    expect(_onCard('Menemen'), findsOneWidget);
    expect(_onCard('kkal'), findsOneWidget);

    await tester.tap(buttonNamed('Bağla'));
    await tester.pumpAndSettle();
    expect(find.byType(DayShareScreen), findsNothing);
    expect(find.byType(DiaryScreen), findsOneWidget);
  });

  testWidgets('a day without meals has nothing to share', (tester) async {
    await _openDiary(tester, isEmpty: true);

    expect(find.text('Nəticəni paylaş'), findsNothing);
  });

  testWidgets('a past day is not called today', (tester) async {
    await _openDiary(tester);
    await goToPath(tester, '/share/day/2026-12-17');

    expect(_onCard('17 dekabr, cümə axşamı'), findsOneWidget);
    expect(_onCard('Günün nəticəsi'), findsOneWidget);
    expect(_onCard('Bu gün'), findsNothing);
  });

  testWidgets('without calories only the protein is left', (tester) async {
    await _openDiary(tester);
    await goToPath(tester, '/share/day/2026-12-18');
    final rings = find.descendant(
      of: find.byType(DayStoryCard),
      matching: find.byType(ProgressRing),
    );
    expect(rings, findsNWidgets(2));

    await tester.tap(find.text('Kalorini göstər'));
    await tester.pumpAndSettle();

    expect(rings, findsOneWidget);
    expect(_onCard('kkal'), findsNothing);
    expect(_onCard('Kalori'), findsNothing);
    expect(_onCard('zülal'), findsOneWidget);
  });

  testWidgets('Instagram gets the card as one picture', (tester) async {
    final sharer = FakeStorySharer();
    await _openDiary(tester, sharer: sharer);
    await goToPath(tester, '/share/day/2026-12-18');
    await tapAndShare(tester, 'Instagram Story');

    final picture = images.decodePng(sharer.picture!);
    expect((picture?.width, picture?.height), (1080, 1920));
    expect(sharer.sticker, isNull);
  });

  testWidgets('fits in every language on small and big phones', (tester) async {
    for (final size in const [Size(360, 640), Size(430, 932)]) {
      for (final language in ['az', 'ru', 'en']) {
        await _openDiary(tester, language: language, size: size);
        await goToPath(tester, '/share/day/2026-12-18');
        expect(tester.takeException(), isNull, reason: '$language $size');
        await tester.pumpWidget(const SizedBox());
      }
    }
  });
}
