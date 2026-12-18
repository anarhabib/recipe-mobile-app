import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';

/// The soft color circles behind every tab. Glass only looks like glass
/// when there is color behind it (`docs/DESIGN.md` §1b).
///
/// Positions come from `design/screens/Home.dc.html`, measured on its
/// 390 × 844 phone, and stretch with the screen.
class ShellBackdrop extends StatelessWidget {
  const new({super.key});

  static const _designWidth = 390.0;
  static const _designHeight = 844.0;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    // (diameter, left edge, top edge, color, opacity), in design pixels.
    final circles = [
      (280.0, 220.0, -90.0, palette.oliveLight, 0.75),
      (200.0, -90.0, 430.0, palette.saffron, 0.55),
      (180.0, 280.0, 600.0, palette.tomato, 0.45),
      (240.0, -40.0, 700.0, palette.oliveLight, 0.6),
    ];

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scaleX = constraints.maxWidth / _designWidth;
          final scaleY = constraints.maxHeight / _designHeight;

          return Stack(
            children: [
              for (final (size, left, top, color, opacity) in circles)
                Positioned(
                  left: left * scaleX,
                  top: top * scaleY,
                  width: size * scaleX,
                  height: size * scaleX,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: .circle,
                      color: color.withValues(alpha: opacity),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
