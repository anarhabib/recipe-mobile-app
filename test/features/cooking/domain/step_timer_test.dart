import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/cooking/domain/step_timer.dart';

void main() {
  const three = Duration(seconds: 3);

  group('StepTimer', () {
    test('starts full and waits', () {
      final timer = StepTimer.ready(three);

      expect(timer.status, StepTimerStatus.ready);
      expect(timer.left, three);
      expect(timer.progress, 0);
      expect(timer.tick(), timer);
    });

    test('counts down only while it runs', () {
      final running = StepTimer.ready(three).start().tick();
      expect(running.left, const Duration(seconds: 2));
      expect(running.progress, closeTo(1 / 3, 0.001));

      final paused = running.pause();
      expect(paused.status, StepTimerStatus.paused);
      expect(paused.tick().left, const Duration(seconds: 2));

      // Continues from where it stopped.
      expect(paused.start().tick().left, const Duration(seconds: 1));
    });

    test('finishes at zero and starts again from the full time', () {
      final done = StepTimer.ready(three).start().tick().tick().tick();

      expect(done.isDone, isTrue);
      expect(done.left, Duration.zero);
      expect(done.progress, 1);
      expect(done.tick(), done);
      expect(done.pause(), done);

      final again = done.start();
      expect(again.isRunning, isTrue);
      expect(again.left, three);
    });

    test('a pause before the start changes nothing', () {
      final timer = StepTimer.ready(three);

      expect(timer.pause(), timer);
    });
  });
}
