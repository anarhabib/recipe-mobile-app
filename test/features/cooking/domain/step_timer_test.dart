import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/cooking/domain/step_timer.dart';

void main() {
  const three = Duration(seconds: 3);
  final start = DateTime(2026, 12, 20, 18);

  DateTime after(int milliseconds) {
    return start.add(Duration(milliseconds: milliseconds));
  }

  group('StepTimer', () {
    test('starts full and waits', () {
      final timer = StepTimer.ready(three);

      expect(timer.status, StepTimerStatus.ready);
      expect(timer.left, three);
      expect(timer.progress, 0);
      expect(timer.tick(after(5000)), timer);
    });

    test('counts down only while it runs', () {
      final running = StepTimer.ready(three).start(start).tick(after(1000));
      expect(running.left, const Duration(seconds: 2));
      expect(running.progress, closeTo(1 / 3, 0.001));

      final paused = running.pause(after(1000));
      expect(paused.status, StepTimerStatus.paused);
      expect(paused.tick(after(60000)).left, const Duration(seconds: 2));

      // Continues from where it stopped, however long the pause was.
      final resumed = paused.start(after(60000)).tick(after(61000));
      expect(resumed.left, const Duration(seconds: 1));
    });

    test('finishes at zero and starts again from the full time', () {
      final done = StepTimer.ready(three).start(start).tick(after(3000));

      expect(done.isDone, isTrue);
      expect(done.left, Duration.zero);
      expect(done.progress, 1);
      expect(done.tick(after(4000)), done);
      expect(done.pause(after(4000)), done);

      final again = done.start(after(5000));
      expect(again.isRunning, isTrue);
      expect(again.left, three);
    });

    test('a pause before the start changes nothing', () {
      final timer = StepTimer.ready(three);

      expect(timer.pause(start), timer);
    });

    test('is right after a long time without ticks', () {
      const halfHour = Duration(minutes: 30);
      final running = StepTimer.ready(halfHour).start(start);

      final later = running.tick(start.add(const Duration(minutes: 10)));
      expect(later.left, const Duration(minutes: 20));

      final tooLate = start.add(const Duration(hours: 2));
      expect(running.tick(tooLate).isDone, isTrue);
      expect(running.pause(tooLate).isDone, isTrue);
    });

    test('a tick a little early or late shows the nearest second', () {
      final running = StepTimer.ready(three).start(start);

      expect(running.tick(after(990)).left, const Duration(seconds: 2));
      expect(running.tick(after(1010)).left, const Duration(seconds: 2));
    });
  });
}
