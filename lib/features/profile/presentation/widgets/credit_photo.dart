import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// The small photo on a credit card. Screen readers skip it: the dish's name
/// is next to it.
class CreditPhoto extends StatelessWidget {
  const new({required this.image, super.key});

  final String image;

  // Most photos are wider than tall, so more than the square's own width is
  // decoded to stay sharp.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    const size = ProfileLayout.creditPhoto;
    final pixels = size * _photoShape * MediaQuery.devicePixelRatioOf(context);
    final empty = ColoredBox(color: AppPalette.of(context).track);

    return ClipRRect(
      borderRadius: ProfileLayout.creditPhotoRadius,
      child: SizedBox.square(
        dimension: size,
        child: Image.asset(
          image,
          fit: .cover,
          cacheWidth: pixels.round(),
          gaplessPlayback: true,
          excludeFromSemantics: true,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
              frame == null && !wasSynchronouslyLoaded ? empty : child,
          errorBuilder: (context, error, stackTrace) => empty,
        ),
      ),
    );
  }
}
