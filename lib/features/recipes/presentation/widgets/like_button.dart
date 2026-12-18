import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The heart on the recipe card. Liking it makes the heart pop and six dots
/// burst out of it (animation 9).
///
/// The like is only kept on screen for now. Saving favorites comes in
/// Phase 3.
class LikeButton extends StatefulWidget {
  const new({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton>
    with SingleTickerProviderStateMixin {
  var _isLiked = false;

  // One controller for both parts: the pop is the first 450 ms of the
  // 600 ms burst.
  late final _burst = AnimationController(
    vsync: this,
    duration: AppDurations.likeBurst,
  );
  late final _dots = CurvedAnimation(
    parent: _burst,
    curve: AppCurves.smoothOut,
  );

  late final _pop = CurvedAnimation(
    parent: _burst,
    curve: Interval(
      0,
      AppDurations.likePop.inMicroseconds /
          AppDurations.likeBurst.inMicroseconds,
    ),
  );

  // Up to 1.4, then a springy settle back to 1. The springy curve is inside
  // the second step, so the sequence itself only sees 0 to 1.
  late final Animation<double> _heartScale = TweenSequence([
    TweenSequenceItem(
      tween: Tween<double>(
        begin: 1,
        end: DiscoverLayout.likePopScale,
      ).chain(CurveTween(curve: AppCurves.smoothOut)),
      weight: 40,
    ),
    TweenSequenceItem(
      tween: Tween<double>(
        begin: DiscoverLayout.likePopScale,
        end: 1,
      ).chain(CurveTween(curve: AppCurves.spring)),
      weight: 60,
    ),
  ]).animate(_pop);

  @override
  void dispose() {
    _pop.dispose();
    _dots.dispose();
    _burst.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _isLiked = !_isLiked);
    if (!_isLiked || ReducedMotion.isOn(context)) return;

    _burst.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final heart = colors.onPrimary;

    return Semantics(
      button: true,
      toggled: _isLiked,
      label: AppLocalizations.of(context).discoverSaveRecipe,
      onTap: _toggle,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: _toggle,
        behavior: .opaque,
        child: SizedBox.square(
          dimension: AppSpacing.tapTarget,
          child: Center(
            child: Stack(
              alignment: .center,
              clipBehavior: .none,
              children: [
                _Circle(color: heart.withValues(alpha: 0.18)),
                if (_isLiked && !ReducedMotion.isOn(context))
                  ..._burstDots(context),
                ScaleTransition(
                  scale: _heartScale,
                  child: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    size: DiscoverLayout.likeIcon,
                    color: heart,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _burstDots(BuildContext context) {
    final dotColors = [
      Theme.of(context).colorScheme.onPrimary,
      AppPalette.of(context).saffron,
    ];

    return [
      for (var index = 0; index < DiscoverLayout.burstDots; index++)
        _BurstDot(
          progress: _dots,
          angle: index * 2 * math.pi / DiscoverLayout.burstDots,
          color: dotColors[index % 2],
        ),
    ];
  }
}

/// The light round background of the heart.
class _Circle extends StatelessWidget {
  const new({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DiscoverLayout.likeVisual,
      height: DiscoverLayout.likeVisual,
      decoration: BoxDecoration(color: color, shape: .circle),
    );
  }
}

/// One dot of the burst: it shoots outward at [angle], shrinks and fades.
class _BurstDot extends StatelessWidget {
  const new({required this.progress, required this.angle, required this.color});

  final Animation<double> progress;

  /// Clockwise from straight up, in radians.
  final double angle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, dot) {
        final value = progress.value;
        final distance = DiscoverLayout.burstDistance * value;
        final offset = Offset(
          math.sin(angle) * distance,
          -math.cos(angle) * distance,
        );

        // Before the first like the burst sits at its end: gone.
        return Transform.translate(
          offset: offset,
          child: Opacity(
            opacity: 1 - value,
            child: Transform.scale(scale: 1 - value, child: dot),
          ),
        );
      },
      child: Container(
        width: DiscoverLayout.burstDot,
        height: DiscoverLayout.burstDot,
        decoration: BoxDecoration(color: color, shape: .circle),
      ),
    );
  }
}
