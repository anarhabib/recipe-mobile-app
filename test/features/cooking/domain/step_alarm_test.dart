import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/cooking/domain/step_alarm.dart';
import 'package:mise/features/cooking/domain/timer_notifier.dart';

import '../../../app/fake_timer_notifier.dart';

void main() {
  final end = DateTime(2026, 12, 20, 18);
  final muchLater = end.add(const Duration(minutes: 5));
  final notice = (endsAt: end, stepTitle: 'Boil', recipeTitle: 'Soup');

  late FakeTimerNotifier phone;
  late int rings;

  Future<StepAlarm> startedAlarm(NoticeAccess access) async {
    phone = FakeTimerNotifier(access: access);
    rings = 0;
    final alarm = StepAlarm(notifier: phone, ring: () async => rings++);
    await alarm.start(notice);

    return alarm;
  }

  group('StepAlarm', () {
    test('in front the app rings, and the notification goes away', () async {
      final alarm = await startedAlarm(.exact);
      expect(phone.shown, notice);

      alarm.finish(now: end, isInFront: true);
      expect(rings, 1);
      expect(phone.shown, isNull);
    });

    test('in the background only the phone rings', () async {
      final alarm = await startedAlarm(.exact);

      alarm.finish(now: end, isInFront: false);
      expect(rings, 0);
      expect(phone.shown, notice);
    });

    test('coming back late does not ring a second time', () async {
      final alarm = await startedAlarm(.exact);

      alarm.finish(now: muchLater, isInFront: true);
      expect(rings, 0);
      expect(phone.shown, isNull);
    });

    test('the app always rings when the phone may not be on time', () async {
      for (final access in [NoticeAccess.none, NoticeAccess.inexact]) {
        for (final isInFront in [true, false]) {
          final alarm = await startedAlarm(access);

          alarm.finish(now: end, isInFront: isInFront);
          expect(rings, 1);
        }
      }
    });

    test('stopping takes the notification away', () async {
      final alarm = await startedAlarm(.exact);

      alarm.stop();
      expect(phone.shown, isNull);
    });

    test('plans again when exact alarms were just allowed', () async {
      final alarm = await startedAlarm(.inexact);
      phone.access = .exact;

      await alarm.refresh();
      alarm.finish(now: end, isInFront: false);
      expect(rings, 0);
    });
  });
}
