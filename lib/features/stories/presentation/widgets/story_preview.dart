import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// A story card scaled down to fit the share sheet. The picture is taken
/// from [pictureKey] at the card's own 360 × 640 size, so the preview's
/// size doesn't change it.
class StoryPreview extends StatelessWidget {
  const new({
    required this.pictureKey,
    required this.card,
    required this.semanticLabel,
    required this.height,
    super.key,
  });

  final GlobalKey pictureKey;
  final Widget card;
  final String semanticLabel;

  /// How tall the preview is on screen. Smaller phones get a smaller one.
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: Center(
          child: AspectRatio(
            aspectRatio: StoryLayout.card.aspectRatio,
            child: ClipRRect(
              borderRadius: AppRadii.listCard,
              child: FittedBox(
                child: RepaintBoundary(key: pictureKey, child: card),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
