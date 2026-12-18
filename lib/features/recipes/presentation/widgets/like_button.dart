import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';

/// The round heart button. When [likes] goes up, the heart jumps and six
/// dots shoot out of it (animation 9).
class LikeButton extends StatefulWidget {
  const new({
    required this.isFavorite,
    required this.likes,
    required this.onTap,
    super.key,
  });

  final bool isFavorite;
  final int likes;
  final VoidCallback onTap;

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton>
    with SingleTickerProviderStateMixin {
  // Starts finished: nothing moves until the first like.
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: AppDurations.likeBurst,
    value: 1,
  );

  late final Animation<double> _heart = _burst.drive(
    TweenSequence([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1, end: SwipeLayout.burstHeart),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: SwipeLayout.burstHeart, end: 1),
        weight: 2,
      ),
    ]).chain(CurveTween(curve: AppCurves.smoothOut)),
  );

  @override
  void didUpdateWidget(LikeButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.likes > oldWidget.likes && !ReducedMotion.isOn(context)) {
      _burst.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _burst.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: widget.onTap,
      toggled: widget.isFavorite,
      semanticLabel: AppLocalizations.of(context).favoriteButton,
      child: Stack(
        alignment: .center,
        clipBehavior: .none,
        children: [
          for (var dot = 0; dot < SwipeLayout.burstDots; dot++)
            _BurstDot(burst: _burst, index: dot),
          Container(
            width: SwipeLayout.button,
            height: SwipeLayout.button,
            decoration: BoxDecoration(
              color: colors.inverseSurface,
              shape: .circle,
              boxShadow: AppShadows.darkButton,
            ),
            child: ScaleTransition(
              scale: _heart,
              child: Icon(
                widget.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                size: SwipeLayout.buttonIcon,
                color: widget.isFavorite
                    ? AppPalette.of(context).saffron
                    : colors.onInverseSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One dot of the burst. It starts behind the button and fades out.
class _BurstDot extends StatelessWidget {
  const new({required this.burst, required this.index});

  final Animation<double> burst;
  final int index;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final angle = 2 * pi * index / SwipeLayout.burstDots;

    return AnimatedBuilder(
      animation: burst,
      builder: (context, dot) {
        final progress = AppCurves.smoothOut.transform(burst.value);

        return Transform.translate(
          offset: Offset.fromDirection(
            angle,
            SwipeLayout.burstDistance * progress,
          ),
          child: Opacity(opacity: 1 - burst.value, child: dot),
        );
      },
      child: Container(
        width: SwipeLayout.burstDot,
        height: SwipeLayout.burstDot,
        decoration: BoxDecoration(
          color: index.isEven ? palette.saffron : palette.tomato,
          shape: .circle,
        ),
      ),
    );
  }
}
