import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/onboarding/presentation/widgets/chevron_shimmer.dart';
import 'package:mise/features/onboarding/presentation/widgets/pulse_knob.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// Slide to start (animation 31): drag the olive knob to the right. Past
/// [WelcomeLayout.slideToStartShare] of the way it runs to the end and calls
/// [onStart]; let go earlier and it slides back.
///
/// A tap does the same as a full slide, for people who can't drag, such as
/// screen reader users.
class StartCookingButton extends StatefulWidget {
  const new({required this.onStart, super.key});

  final VoidCallback onStart;

  @override
  State<StartCookingButton> createState() => _StartCookingButtonState();
}

class _StartCookingButtonState extends State<StartCookingButton>
    with SingleTickerProviderStateMixin {
  // 0 is the knob at the left, 1 at the right end.
  late final _slide = AnimationController(vsync: this);

  /// How far the knob can travel, in pixels. Set on every layout.
  var _travel = 0.0;

  void _drag(DragUpdateDetails details) {
    if (_travel == 0) return;

    _slide.value += (details.primaryDelta ?? 0) / _travel;
  }

  void _release(DragEndDetails details) {
    if (_slide.value >= WelcomeLayout.slideToStartShare) {
      unawaited(_finish());
    } else {
      unawaited(_slideTo(0));
    }
  }

  Future<void> _finish() async {
    await _slideTo(1);
    if (mounted) widget.onStart();
  }

  TickerFuture _slideTo(double target) {
    return _slide.animateTo(
      target,
      duration: ReducedMotion.duration(context, AppDurations.knobSlide),
      curve: AppCurves.smoothOut,
    );
  }

  @override
  void dispose() {
    _slide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const padding = AppSpacing.gap6;
        _travel = math.max(
          0,
          constraints.maxWidth - WelcomeLayout.knobSize - padding * 2,
        );

        return GestureDetector(
          onHorizontalDragUpdate: _drag,
          onHorizontalDragEnd: _release,
          child: Pressable(
            onTap: _finish,
            pressedScale: 0.97,
            child: _Track(slide: _slide, travel: _travel),
          ),
        );
      },
    );
  }
}

/// The white pill: the label and arrows, which fade as the knob passes,
/// and the knob itself.
class _Track extends StatelessWidget {
  const new({required this.slide, required this.travel});

  final Animation<double> slide;
  final double travel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const knobRoom = WelcomeLayout.knobSize + AppSpacing.gap14;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.pill,
        boxShadow: AppShadows.soft,
      ),
      child: Padding(
        padding: const .all(AppSpacing.gap6),
        child: Stack(
          alignment: .centerLeft,
          children: [
            FadeTransition(
              opacity: ReverseAnimation(slide),
              child: Padding(
                padding: const .only(left: knobRoom, right: AppSpacing.gap16),
                child: Row(
                  spacing: AppSpacing.gap8,
                  children: [
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context).welcomeStartCooking,
                        style: AppTypography.button.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    const ChevronShimmer(),
                  ],
                ),
              ),
            ),
            AnimatedBuilder(
              animation: slide,
              builder: (context, child) => Transform.translate(
                offset: Offset(slide.value * travel, 0),
                child: child,
              ),
              child: const PulseKnob(),
            ),
          ],
        ),
      ),
    );
  }
}
