import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/widgets/catalog_photo.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// The small photo on a credit card. Screen readers skip it: the dish's name
/// is next to it.
class CreditPhoto extends StatelessWidget {
  const new({required this.image, super.key});

  /// The file name, such as `shah-plov.jpg`.
  final String image;

  // Most photos are wider than tall, so more than the square's own width is
  // decoded to stay sharp.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    const size = ProfileLayout.creditPhoto;
    final pixels = size * _photoShape * MediaQuery.devicePixelRatioOf(context);

    return ClipRRect(
      borderRadius: ProfileLayout.creditPhotoRadius,
      child: SizedBox.square(
        dimension: size,
        child: CatalogPhoto(
          file: image,
          decodeWidth: pixels.round(),
          standIn: ({required isMissing}) =>
              ColoredBox(color: AppPalette.of(context).track),
        ),
      ),
    );
  }
}
