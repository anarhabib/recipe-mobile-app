import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/presentation/widgets/mise_logo.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The splash morph (animation 1): a full olive screen with the logo shrinks
/// into a small rounded tile, then fades away and leaves Welcome below.
///
/// It plays once, can't be tapped, and is skipped when animations are off.
class SplashOverlay extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay>
    with SingleTickerProviderStateMixin {
  late final _timeline = AnimationController(
    vsync: this,
    duration: AppDurations.splash,
  );

  // Each part plays in its own slice of the 1.6 s, like the HTML keyframes.
  late final CurvedAnimation _logoIn = _slice(0, 0.25);
  late final CurvedAnimation _logoShrink = _slice(0.25, 0.62);
  late final CurvedAnimation _shrink = _slice(0.3, 0.62);
  late final CurvedAnimation _fade = _slice(0.8, 1);

  var _hasStarted = false;
  var _isDone = false;

  CurvedAnimation _slice(double begin, double end) {
    return CurvedAnimation(
      parent: _timeline,
      curve: Interval(begin, end, curve: AppCurves.dramatic),
    );
  }

  // Not initState: reading the animation setting needs the context.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStarted) return;

    _hasStarted = true;
    if (ReducedMotion.isOn(context)) {
      _isDone = true;

      return;
    }
    _timeline
      ..addStatusListener(_removeWhenDone)
      ..forward();
  }

  void _removeWhenDone(AnimationStatus status) {
    if (status.isCompleted) setState(() => _isDone = true);
  }

  @override
  void dispose() {
    for (final slice in [_logoIn, _logoShrink, _shrink, _fade]) {
      slice.dispose();
    }
    _timeline.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isDone) return const SizedBox.shrink();

    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _timeline,
          builder: (context, child) => Opacity(
            opacity: 1 - _fade.value,
            child: Transform.scale(
              scale: 1 - (1 - WelcomeLayout.splashEndScale) * _fade.value,
              child: child,
            ),
          ),
          child: Stack(
            children: [
              _ShrinkingTile(progress: _shrink),
              Center(
                child: _SplashLogo(fadeIn: _logoIn, shrink: _logoShrink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The olive area: the whole screen at first, a 92 px tile at the end.
class _ShrinkingTile extends AnimatedWidget {
  const new({required Animation<double> progress})
    : super(listenable: progress);

  @override
  Widget build(BuildContext context) {
    final progress = (listenable as Animation<double>).value;

    return LayoutBuilder(
      builder: (context, constraints) {
        final screen = Offset.zero & constraints.biggest;
        final tile = Rect.fromCenter(
          center: screen.center,
          width: WelcomeLayout.splashTile,
          height: WelcomeLayout.splashTile,
        );

        return Stack(
          children: [
            Positioned.fromRect(
              rect: Rect.lerp(screen, tile, progress) ?? tile,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.lerp(
                    BorderRadius.zero,
                    AppRadii.card,
                    progress,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SplashLogo extends StatelessWidget {
  const new({required this.fadeIn, required this.shrink});

  final Animation<double> fadeIn;
  final Animation<double> shrink;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const scaleChange =
        WelcomeLayout.splashLogoStartScale - WelcomeLayout.splashLogoEndScale;

    return FadeTransition(
      opacity: fadeIn,
      child: AnimatedBuilder(
        animation: shrink,
        builder: (context, child) => Transform.scale(
          scale:
              WelcomeLayout.splashLogoStartScale - scaleChange * shrink.value,
          child: child,
        ),
        child: MiseLogo(
          style: AppTypography.logoSplash,
          color: colors.onPrimary,
          dotColor: colors.secondary,
        ),
      ),
    );
  }
}
