import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The round white arrow knob on Start cooking. A white ring keeps
/// spreading out from it and fading (animation 5), to draw the eye to it.
class PulseKnob extends StatefulWidget {
  const new({super.key});

  @override
  State<PulseKnob> createState() => _PulseKnobState();
}

class _PulseKnobState extends State<PulseKnob>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: AppDurations.ctaPulseLoop,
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
    final colors = Theme.of(context).colorScheme;
    const size = WelcomeLayout.knobSize;

    return AnimatedBuilder(
      animation: _spread,
      builder: (context, child) {
        final progress = _spread.value;
        final ringOpacity = WelcomeLayout.pulseStartOpacity * (1 - progress);

        // A shadow with no blur draws a sharp ring around the circle.
        return DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            shape: .circle,
            boxShadow: [
              if (_pulse.isAnimating)
                BoxShadow(
                  color: colors.surface.withValues(alpha: ringOpacity),
                  spreadRadius: WelcomeLayout.pulseSpread * progress,
                ),
            ],
          ),
          child: child,
        );
      },
      child: SizedBox.square(
        dimension: size,
        child: Icon(
          Icons.arrow_forward,
          size: WelcomeLayout.knobIcon,
          color: colors.onSurface,
        ),
      ),
    );
  }
}
