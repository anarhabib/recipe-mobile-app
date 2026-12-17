import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The two soft circles behind everything on Welcome.
class WelcomeBackdrop extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    const bigSize = WelcomeLayout.bigBlobSize;

    return ExcludeSemantics(
      child: Stack(
        children: [
          Positioned(
            left: screenWidth / 2 + WelcomeLayout.bigBlobShift - bigSize / 2,
            top: WelcomeLayout.bigBlobTop,
            child: _Circle(size: bigSize, color: palette.oliveTint),
          ),
          Positioned(
            left: WelcomeLayout.smallBlobLeft,
            top: WelcomeLayout.smallBlobTop,
            child: Opacity(
              opacity: WelcomeLayout.smallBlobOpacity,
              child: _Circle(
                size: WelcomeLayout.smallBlobSize,
                color: palette.saffron,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const new({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color, shape: .circle),
      child: SizedBox.square(dimension: size),
    );
  }
}
