import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// A saffron dot on the ring while the timer runs. A soft ring keeps
/// spreading out from it. With animations off the dot stays still.
class TimerPulseDot extends StatefulWidget {
  const new({super.key});

  @override
  State<TimerPulseDot> createState() => _TimerPulseDotState();
}

class _TimerPulseDotState extends State<TimerPulseDot>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: AppDurations.timerPulseLoop,
  );
  late final _spread = CurvedAnimation(
    parent: _pulse,
    curve: AppCurves.easeOut,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ReducedMotion.isOn(context)) {
      _pulse.reset();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat();
    }
  }

  @override
  void dispose() {
    _spread.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final saffron = AppPalette.of(context).saffron;

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _spread,
        builder: (context, _) {
          final progress = _spread.value;
          final opacity = CookLayout.pulseOpacity * (1 - progress);

          return DecoratedBox(
            decoration: BoxDecoration(
              color: saffron,
              shape: .circle,
              boxShadow: [
                if (_pulse.isAnimating)
                  BoxShadow(
                    color: saffron.withValues(alpha: opacity),
                    spreadRadius: CookLayout.pulseSpread * progress,
                  ),
              ],
            ),
            child: const SizedBox.square(dimension: CookLayout.pulseSize),
          );
        },
      ),
    );
  }
}
