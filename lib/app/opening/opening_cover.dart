import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/opening/opening_motion.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/nush_loader.dart';

/// The olive area of the opening with the logo in its middle. It starts as
/// the whole screen and ends exactly on [badge]. Without a badge it fades
/// away instead.
class OpeningCover extends StatelessWidget {
  const new({
    required this.motion,
    required this.badge,
    required this.isLoading,
    super.key,
  });

  final OpeningMotion motion;
  final Rect? badge;

  /// Whether the logo's dots show that the app is still loading.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final screen = Offset.zero & MediaQuery.sizeOf(context);
    final badge = this.badge;

    // Material gives the logo a plain text style: there is no page here.
    return ExcludeSemantics(
      child: Material(
        type: .transparency,
        child: AnimatedBuilder(
          animation: motion.controller,
          builder: (context, logo) {
            final progress = motion.shrink.value;
            final place = badge == null ? screen : _place(screen, badge);

            return Stack(
              children: [
                Positioned.fromRect(
                  rect: place,
                  child: Opacity(
                    opacity: badge == null ? 1 - progress : 1,
                    child: _OliveArea(
                      radius: badge == null
                          ? 0
                          : place.shortestSide / 2 * _ahead(progress, 3),
                      logoScale: badge == null ? 1 : _logoScale(progress),
                      child: logo ?? const SizedBox.shrink(),
                    ),
                  ),
                ),
              ],
            );
          },
          child: _Logo(isLoading: isLoading),
        ),
      ),
    );
  }

  /// Where the olive is now: its size and its middle move separately. The
  /// height shrinks ahead of the width, so it is a soft pill on the way and
  /// not a square.
  Rect _place(Rect screen, Rect badge) {
    final shrink = motion.shrink.value;
    final width = lerpDouble(screen.width, badge.width, shrink);
    final height = lerpDouble(screen.height, badge.height, _ahead(shrink, 2));
    final center = Offset.lerp(screen.center, badge.center, motion.rise.value);

    return Rect.fromCenter(
      center: center ?? badge.center,
      width: width ?? badge.width,
      height: height ?? badge.height,
    );
  }

  /// [progress], but running ahead of it: more so with a higher [power].
  static double _ahead(double progress, int power) =>
      1 - math.pow(1 - progress, power).toDouble();

  /// From the big logo to the badge's.
  static double _logoScale(double progress) {
    final badgeSize = AppTypography.logoBadge.fontSize ?? 1;
    final openingSize = AppTypography.logoOpening.fontSize ?? 1;

    return lerpDouble(1, badgeSize / openingSize, progress) ?? 1;
  }
}

class _OliveArea extends StatelessWidget {
  const new({
    required this.radius,
    required this.logoScale,
    required this.child,
  });

  final double radius;
  final double logoScale;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // White status bar icons, only while the olive is behind them.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(radius),
        ),
        // The big logo is scaled down, so it needs more room than the badge.
        child: OverflowBox(
          minWidth: 0,
          minHeight: 0,
          maxWidth: .infinity,
          maxHeight: .infinity,
          child: Transform.scale(scale: logoScale, child: child),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const new({required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return NushLoader(
      style: AppTypography.logoOpening,
      color: colors.onPrimary,
      dotColor: colors.secondary,
      isLoading: isLoading,
    );
  }
}
