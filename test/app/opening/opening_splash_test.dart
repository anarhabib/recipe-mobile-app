import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/opening/opening_cover.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/widgets/nush_badge.dart';
import 'package:mise/core/widgets/nush_logo.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';

import '../open_app.dart';

/// What the phone has saved after Welcome was finished once.
LocalStore _storeAfterWelcome() {
  final store = MemoryLocalStore();
  final container = ProviderContainer(
    overrides: [localStoreProvider.overrideWithValue(store)],
  );
  container.read(welcomeSeenProvider.notifier).markSeen();
  container.dispose();

  return store;
}

/// The olive area, which is the only filled box that is the cover's own.
Rect _olive(WidgetTester tester) {
  return tester.getRect(
    find
        .descendant(
          of: find.byType(OpeningCover),
          matching: find.byType(DecoratedBox),
        )
        .first,
  );
}

const _beforeShrinking = Duration(milliseconds: 400);

void main() {
  final cover = find.byType(OpeningCover);

  testWidgets('the first start ends on the badge of Welcome', (tester) async {
    await tester.pumpWidget(testApp());
    await drawFirstFrames(tester);
    await tester.pump(_beforeShrinking);
    expect(_olive(tester), Offset.zero & const Size(800, 600));
    final logo = find.descendant(of: cover, matching: find.byType(NushLogo));
    expect(tester.getCenter(logo), const Offset(400, 300));

    // The frame that measures the badge, then almost the end.
    await tester.pump(const Duration(milliseconds: 100));
    final badge = tester.getRect(find.byType(NushBadge));

    // It rises a little above its place, and then sits down.
    await tester.pump(AppDurations.openingLand * 0.87);
    expect(_olive(tester).center.dy, lessThan(badge.center.dy - 3));
    await tester.pump(AppDurations.openingLand * 0.129);

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect((_olive(tester).center - badge.center).distance, lessThan(1));
    expect(_olive(tester).width, closeTo(badge.width, 1));

    await tester.pump(const Duration(milliseconds: 10));
    expect(cover, findsNothing);
  });

  testWidgets('later starts are shorter and end on Discover', (tester) async {
    await tester.pumpWidget(testApp(store: _storeAfterWelcome()));
    await drawFirstFrames(tester);
    expect(find.byType(DiscoverScreen), findsOneWidget);
    expect(cover, findsOneWidget);

    const shown = AppDurations.openingHoldShort;
    await tester.pump(shown);
    await tester.pump(AppDurations.openingLand);
    await tester.pump(const Duration(milliseconds: 10));

    expect(cover, findsNothing);
    expect(find.byType(NushBadge), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('with animations off there is no opening', (tester) async {
    await openApp(tester);

    expect(cover, findsNothing);
    expect(find.byType(NushBadge), findsOneWidget);
  });
}
