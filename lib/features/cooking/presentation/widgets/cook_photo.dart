import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/catalog_photo.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';

/// The dish's photo, dimmed, behind the top of How to make. It melts into
/// the dark background. Decoration only: the dish's name is written over it.
class CookPhoto extends StatelessWidget {
  const new({required this.image, super.key});

  /// The file name. Without one the screen stays dark.
  final String? image;

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.inverseSurface;

    return Stack(
      fit: .expand,
      children: [
        Opacity(
          opacity: CookLayout.photoOpacity,
          child: CatalogPhoto(
            file: image,
            size: .full,
            standIn: CatalogPhoto.nothing,
          ),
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
