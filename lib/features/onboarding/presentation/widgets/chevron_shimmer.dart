import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Three small arrows (›››) that light up one after another (animation 5),
/// pointing toward where Start cooking goes.
class ChevronShimmer extends StatefulWidget {
  const new({super.key});

  static const count = 3;

  @override
  State<ChevronShimmer> createState() => _ChevronShimmerState();
}

class _ChevronShimmerState extends State<ChevronShimmer>
    with SingleTickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: AppDurations.chevronLoop,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (ReducedMotion.isOn(context)) {
      _loop.stop();
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  /// Dim at the start and end of its turn, bright in the middle, eased like
  /// the HTML's ease-in-out. Each next arrow runs 0.2 s behind.
  double _opacity(int index) {
    if (!_loop.isAnimating) return 1;

    final lag =
        AppDurations.chevronStagger.inMilliseconds /
        AppDurations.chevronLoop.inMilliseconds;
    final turn = (_loop.value - lag * index) % 1;
    final brightness = (1 - math.cos(turn * 2 * math.pi)) / 2;
    const dim = WelcomeLayout.chevronDimOpacity;

    return dim + (1 - dim) * brightness;
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.button.copyWith(
      color: Theme.of(context).colorScheme.surface
          .withValues(alpha: WelcomeLayout.chevronOpacity),
    );

    // The arrows only decorate the button's text.
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _loop,
        builder: (context, _) => Row(
          mainAxisSize: .min,
          children: [
            for (var index = 0; index < ChevronShimmer.count; index++)
              Opacity(
                opacity: _opacity(index),
                child: Text('›', style: style),
              ),
          ],
        ),
      ),
    );
  }
}
