import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/utils/clock_text.dart';
import 'package:mise/features/cooking/domain/step_timer.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/cooking/presentation/widgets/timer_button.dart';
import 'package:mise/features/cooking/presentation/widgets/timer_pulse_dot.dart';
import 'package:mise/features/cooking/presentation/widgets/timer_ring.dart';

/// The step's timer: the ring with the clock and its button inside.
class CookTimer extends StatelessWidget {
  const new({
    required this.timer,
    required this.stepIndex,
    required this.onToggle,
    super.key,
  });

  final StepTimer timer;

  /// Gives every step its own ring, so a new step starts empty instead of
  /// slowly running back.
  final int stepIndex;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return _RingEnter(
      child: SizedBox.square(
        dimension: CookLayout.timerSize,
        child: Stack(
          alignment: .center,
          children: [
            TimerRing(key: ValueKey(stepIndex), timer: timer),
            _Clock(timer: timer, onToggle: onToggle),
            if (timer.isRunning)
              const Positioned(
                right: CookLayout.pulseInset,
                top: CookLayout.pulseInset,
                child: TimerPulseDot(),
              ),
          ],
        ),
      ),
    );
  }
}

/// The label, the time left and the button.
class _Clock extends StatelessWidget {
  const new({required this.timer, required this.onToggle});

  final StepTimer timer;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final white = Theme.of(context).colorScheme.onInverseSurface;
    final label = switch (timer.status) {
      .ready || .paused => texts.cookTimerReady,
      .running => texts.cookTimerRunning,
      .done => texts.cookTimerDone,
    };

    return Column(
      mainAxisSize: .min,
      spacing: CookLayout.timerGap,
      children: [
        Semantics(
          // Screen readers say "Time's up" by themselves.
          liveRegion: timer.isDone,
          child: Text(
            label,
            style: AppTypography.captionSmall.copyWith(color: white),
          ),
        ),
        Text(
          clockText(timer.left),
          style: AppTypography.timer.copyWith(color: white),
        ),
        Padding(
          padding: const .only(top: AppSpacing.gap8),
          child: TimerButton(status: timer.status, onTap: onToggle),
        ),
      ],
    );
  }
}

/// The ring turns, grows and fades in once when it first appears.
class _RingEnter extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, AppDurations.timerRingEnter),
      child: child,
      builder: (context, time, child) {
        // The movement springs past its end; the fade must not.
        final moved = AppCurves.plateDrop.transform(time);
        final scale = lerpDouble(CookLayout.ringEnterScale, 1, moved) ?? 1;

        return Opacity(
          opacity: AppCurves.smoothOut.transform(time),
          child: Transform.rotate(
            angle: CookLayout.ringEnterTurn * (1 - moved),
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
    );
  }
}
