import 'dart:ui';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// The dish's photo across the whole top of Recipe detail
/// (`docs/DESIGN.md` §1d), with a soft dark shade at the top so the round
/// buttons stay readable.
///
/// Coming from Discover, the round card photo flies here and opens into
/// this rectangle (animation 11). Opened from a link, the photo settles
/// from a slight zoom and fades in instead.
class RecipeHeaderPhoto extends StatelessWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final photo = _Photo(image: recipe.image, fallback: recipe.plateColors);

    return Semantics(
      image: true,
      label: recipe.title.resolve(languageCode),
      excludeSemantics: true,
      child: Hero(
        tag: 'photo-${recipe.id}',
        flightShuttleBuilder: (context, animation, direction, from, to) =>
            _RoundingPhoto(animation: animation, child: photo),
        child: Stack(
          fit: .expand,
          children: [
            photo
                .animateOnce(context)
                .fadeIn(
                  duration: AppDurations.heroEnter,
                  curve: AppCurves.smoothOut,
                )
                .scale(
                  begin: const Offset(
                    RecipeDetailLayout.photoSettle,
                    RecipeDetailLayout.photoSettle,
                  ),
                  end: const Offset(1, 1),
                  duration: AppDurations.heroEnter,
                  curve: AppCurves.smoothOut,
                ),
            const _TopShade(),
          ],
        ),
      ),
    );
  }
}

/// The flying photo: a circle at the start of the flight (the Discover
/// card), a plain rectangle at the end (this header).
class _RoundingPhoto extends StatelessWidget {
  const new({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => AnimatedBuilder(
        animation: animation,
        child: child,
        builder: (context, photo) {
          final round = constraints.biggest.shortestSide / 2;
          final radius = lerpDouble(round, 0, animation.value) ?? 0;

          return ClipRRect(borderRadius: .circular(radius), child: photo);
        },
      ),
    );
  }
}

/// The photo filling its box, or the recipe's first color without one.
class _Photo extends StatelessWidget {
  const new({required this.image, required this.fallback});

  final String? image;
  final List<int> fallback;

  @override
  Widget build(BuildContext context) {
    final color = ColoredBox(
      color: fallback.isEmpty
          ? Theme.of(context).colorScheme.primary
          : Color(fallback.first),
    );
    final path = image;
    if (path == null) return color;

    // Decoded at full size: the header is about as wide as the phone, and
    // the photos are only 960 px.
    return Image.asset(
      path,
      fit: .cover,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
          frame == null && !wasSynchronouslyLoaded ? color : child,
      errorBuilder: (context, error, stackTrace) => color,
    );
  }
}

/// A dark shade fading down from the top edge.
class _TopShade extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.inverseSurface;

    return Align(
      alignment: .topCenter,
      child: SizedBox(
        height: RecipeDetailLayout.shadeHeight,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                ink.withValues(alpha: RecipeDetailLayout.shadeAlpha),
                ink.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
