import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// The dark glass pill of a toast. While [animation] goes from 0 to 1 it
/// drops in as a small capsule, stretches to its full width, and the texts
/// sharpen out of a blur. Played backward, it leaves the same way.
class ToastIsland extends StatelessWidget {
  const new({
    required this.animation,
    required this.title,
    required this.message,
    super.key,
  });

  final Animation<double> animation;
  final String title;
  final String message;

  // Parts of the 0.7 s: the capsule drops in, then stretches. The texts
  // start at 0.3 s.
  static const _drop = Interval(0, 0.35, curve: AppCurves.smoothOut);
  static const _stretch = Interval(0.35, 1, curve: AppCurves.smoothOut);
  static const _text = Interval(0.43, 1, curve: AppCurves.smoothOut);

  static const _dropDistance = 14.0;
  static const _startScale = 0.9;
  static const _startWidth = 0.24;
  static const _textBlur = 6.0;

  static const _icon = 36.0;
  static const _inset = 11.0;
  static final BorderRadius _radius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(_icon / 2)),
    _inset,
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => AnimatedBuilder(
        animation: animation,
        builder: (context, content) {
          final time = animation.value;
          final drop = _drop.transform(time);
          final width = lerpDouble(_startWidth, 1, _stretch.transform(time));

          return Opacity(
            opacity: drop,
            child: Transform.translate(
              offset: Offset(0, -_dropDistance * (1 - drop)),
              child: Transform.scale(
                scale: lerpDouble(_startScale, 1, drop),
                child: Center(
                  heightFactor: 1,
                  child: GlassSurface(
                    dark: true,
                    fill: AppGlass.darkCard,
                    borderRadius: _radius,
                    shadows: AppShadows.toast,
                    // Shows the middle part of the full-width content.
                    child: Align(
                      widthFactor: width,
                      heightFactor: 1,
                      child: _Sharpen(
                        progress: _text.transform(time),
                        child: content,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        child: SizedBox(
          width: constraints.maxWidth,
          child: _Content(title: title, message: message),
        ),
      ),
    );
  }
}

/// Fades its child in out of a blur.
class _Sharpen extends StatelessWidget {
  const new({required this.progress, required this.child});

  final double progress;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final sigma = ToastIsland._textBlur * (1 - progress);

    return Opacity(
      opacity: progress,
      child: ImageFiltered(
        enabled: sigma > 0,
        imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: child,
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({required this.title, required this.message});

  final String title;
  final String message;

  static const _check = 20.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(
        ToastIsland._inset,
        ToastIsland._inset,
        AppSpacing.gap16,
        ToastIsland._inset,
      ),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          Container(
            width: ToastIsland._icon,
            height: ToastIsland._icon,
            decoration: const BoxDecoration(
              color: AppColors.onDark,
              shape: .circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              size: _check,
              // The circle is white in both modes.
              color: AppColors.ink,
            ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: title,
                style: AppTypography.captionStrong,
                children: [
                  TextSpan(text: ' $message', style: AppTypography.caption),
                ],
              ),
              style: const TextStyle(color: AppColors.onDark),
            ),
          ),
        ],
      ),
    );
  }
}
