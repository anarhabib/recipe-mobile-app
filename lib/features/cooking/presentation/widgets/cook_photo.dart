import 'package:material_ui/material_ui.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';

/// The dish's photo, dimmed, behind the top of How to make. It melts into
/// the dark background. Decoration only: the dish's name is written over it.
class CookPhoto extends StatelessWidget {
  const new({required this.image, super.key});

  /// The asset path. Without one the screen stays dark.
  final String? image;

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.inverseSurface;
    final path = image;

    return Stack(
      fit: .expand,
      children: [
        if (path != null)
          Image.asset(
            path,
            fit: .cover,
            opacity: const AlwaysStoppedAnimation(CookLayout.photoOpacity),
            gaplessPlayback: true,
            excludeFromSemantics: true,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [
                ink.withValues(alpha: CookLayout.shadeTop),
                ink.withValues(alpha: CookLayout.shadeMiddle),
                ink,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
