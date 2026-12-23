import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/widgets/glass_edge_painter.dart';
import 'package:nush/core/widgets/outer_shadow_painter.dart';

/// Frosted glass (`docs/DESIGN.md` §1b). Wrap any floating card, chip,
/// button or bar in it.
///
/// Plain glass is the light surface color at 55%. A [tinted] button keeps its
/// own [fill] color, such as olive at 88%, with a softer edge.
///
/// [dark] glass, on dark screens, is a faint light fill with faint edges.
/// Put light text on it.
///
/// Glass that sits on other glass, such as a card inside a sheet, passes
/// `blurred: false`: it keeps the fill and the light edges but doesn't blur
/// again, because stacked blurs are slow and look muddy (§1b).
///
/// When the phone asks for high contrast, the glass becomes nearly solid and
/// stops blurring, so text on it stays readable.
class GlassSurface extends StatelessWidget {
  const new({
    required this.child,
    required this.borderRadius,
    this.fill,
    this.tinted = false,
    this.dark = false,
    this.shadows,
    this.blurred = true,
    super.key,
  });

  final Widget child;
  final BorderRadius borderRadius;

  /// The color with its opacity. Null means the light surface at
  /// [AppGlass.lightFill], or at [AppGlass.darkFill] when [dark].
  final Color? fill;
  final bool tinted;
  final bool dark;

  /// Null means a soft shadow, or none for [dark] glass: on a dark screen a
  /// shadow shows as a smudge under the shape.
  final List<BoxShadow>? shadows;
  final bool blurred;

  @override
  Widget build(BuildContext context) {
    final highContrast = MediaQuery.highContrastOf(context);
    final palette = AppPalette.of(context);
    final color =
        fill ??
        Theme.of(context).colorScheme.surface
            .withValues(alpha: dark ? AppGlass.darkFill : AppGlass.lightFill);
    // Clear glass, such as the open tab's circle, stays clear: it shows
    // what lies behind it on purpose.
    final shownColor = highContrast && color.a > 0
        ? (dark ? palette.darkSurface : color).withValues(
            alpha: AppGlass.solidFill,
          )
        : color;
    final sigma = tinted ? AppGlass.tintedBlur : AppGlass.blur;

    final glass = CustomPaint(
      foregroundPainter: GlassEdgePainter(
        borderRadius: borderRadius,
        tinted: tinted,
        dark: dark,
        plainBorder: palette.glassBorder,
        plainHighlight: palette.glassHighlight,
      ),
      child: ColoredBox(color: shownColor, child: child),
    );

    // Blur is expensive, so each surface repaints on its own layer.
    return RepaintBoundary(
      child: CustomPaint(
        painter: OuterShadowPainter(
          borderRadius: borderRadius,
          shadows:
              shadows ??
              (dark || !palette.glassShadows ? const [] : AppShadows.glass),
        ),
        child: ClipRRect(
          borderRadius: borderRadius,
          child: highContrast || !blurred
              ? glass
              : BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                  child: glass,
                ),
        ),
      ),
    );
  }
}
