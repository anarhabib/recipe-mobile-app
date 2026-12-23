import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';

import '../../../app/fake_timer_notifier.dart';
import '../../recipes/presentation/screens/recipe_detail_test_helpers.dart';
import 'cook_test_helpers.dart';

void main() {
  group('Cooking mode extras', () {
    testWidgets('the screen stays on only while How to make is open', (
      tester,
    ) async {
      final calls = <bool>[];
      setScreen(tester, const Size(390, 844));
      await openCook(tester, keepAwake: ({required on}) async => calls.add(on));
      expect(calls, [true]);

      await tester.tap(find.text('Növbəti addım'));
      await tester.pumpAndSettle();
      expect(calls, [true]);

      await tester.tap(buttonNamed('Bişirməni bağla'));
      await tester.pumpAndSettle();
      expect(calls, [true, false]);
    });

    testWidgets('rings once every time the timer finishes', (tester) async {
      var rings = 0;
      setScreen(tester, const Size(390, 844));
      await openCook(tester, ring: () async => rings++);

      await tester.tap(find.text('Başla'));
      await tester.pump(const Duration(minutes: 29));
      expect(rings, 0);

      await tester.pump(const Duration(minutes: 5));
      expect(rings, 1);

      await tester.tap(find.text('Yenidən'));
      await tester.pump(const Duration(minutes: 30));
      expect(rings, 2);
    });

    testWidgets('shows the right time at once when the app comes back', (
      tester,
    ) async {
      var rings = 0;
      var now = DateTime(2026, 12, 20, 18);
      setScreen(tester, const Size(390, 844));
      await openCook(tester, clock: () => now, ring: () async => rings++);
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Time passes, but the paused app gets no ticks.
      now = now.add(const Duration(minutes: 10));
      await _leaveAndReturn(tester);
      expect(find.text('20:00'), findsOneWidget);
      expect(rings, 0);

      now = now.add(const Duration(hours: 1));
      await _leaveAndReturn(tester);
      expect(find.text('Vaxt bitdi'), findsOneWidget);
      expect(rings, 1);
    });

    testWidgets('the lock screen shows the running timer', (tester) async {
      final phone = FakeTimerNotifier(access: .exact);
      setScreen(tester, const Size(390, 844));
      await openCook(tester, notifier: phone);
      expect(phone.shown, isNull);

      await tester.tap(find.text('Başla'));
      await tester.pump(const Duration(seconds: 1));
      final now = tester.binding.clock.now();
      expect(phone.shown?.recipeTitle, 'Şah plov');
      expect(
        phone.shown?.endsAt.difference(now),
        const Duration(minutes: 29, seconds: 59),
      );

      await tester.tap(find.text('Fasilə'));
      await tester.pumpAndSettle();
      expect(phone.shown, isNull);

      await tester.tap(find.text('Davam'));
      await tester.pump();
      expect(phone.shown, isNotNull);

      await tester.tap(buttonNamed('Bişirməni bağla'));
      await tester.pumpAndSettle();
      expect(phone.shown, isNull);
    });

    testWidgets('opening the app takes the finished alarm away', (
      tester,
    ) async {
      var rings = 0;
      final phone = FakeTimerNotifier(access: .exact);
      setScreen(tester, const Size(390, 844));
      await openCook(tester, notifier: phone, ring: () async => rings++);
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Android may keep the app awake in the background.
      const away = <AppLifecycleState>[.inactive, .hidden, .paused];
      away.forEach(tester.binding.handleAppLifecycleStateChanged);
      await tester.pump(const Duration(minutes: 31));
      expect(phone.shown, isNotNull);

      const back = <AppLifecycleState>[.hidden, .inactive, .resumed];
      back.forEach(tester.binding.handleAppLifecycleStateChanged);
      await tester.pump();
      expect(phone.shown, isNull);
      expect(rings, 0);
    });

    for (final language in ['az', 'ru', 'en']) {
      testWidgets('asks once for exact alarms in $language', (tester) async {
        final texts = lookupAppLocalizations(Locale(language));
        final phone = FakeTimerNotifier(access: .inexact);
        setScreen(tester, const Size(360, 640));
        await openCook(tester, language: language, notifier: phone);

        await tester.tap(find.text(texts.cookTimerStart));
        await tester.pumpAndSettle();
        expect(find.text(texts.cookExactTitle), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text(texts.cookExactAllow));
        await tester.pumpAndSettle();
        expect(phone.settingsOpened, 1);

        await tester.tap(find.text(texts.cookTimerPause));
        await tester.pumpAndSettle();
        await tester.tap(find.text(texts.cookTimerResume));
        await tester.pumpAndSettle();
        expect(find.text(texts.cookExactTitle), findsNothing);
      });
    }
  });
}

Future<void> _leaveAndReturn(WidgetTester tester) async {
  const states = <AppLifecycleState>[
    .inactive,
    .hidden,
    .paused,
    .hidden,
    .inactive,
    .resumed,
  ];
  states.forEach(tester.binding.handleAppLifecycleStateChanged);
  await tester.pump();
}
