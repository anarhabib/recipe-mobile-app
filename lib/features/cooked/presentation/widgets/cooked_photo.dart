import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/catalog_photo.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';

/// Somebody's photo of the dish, filling its whole box. A quiet plate is
/// there while it loads.
class CookedPhoto extends StatelessWidget {
  const new({required this.post, this.decodeWidth, super.key});

  final CookedPost post;

  /// Decodes small photos at fewer pixels, to save memory.
  final int? decodeWidth;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return CatalogPhoto(
      file: post.image,
      decodeWidth: decodeWidth,
      standIn: ({required isMissing}) => ColoredBox(
        color: colors.surface,
        child: Icon(Icons.restaurant_rounded, color: colors.onSurfaceVariant),
      ),
    );
  }
}
