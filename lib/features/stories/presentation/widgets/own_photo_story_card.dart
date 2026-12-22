import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';
import 'package:mise/features/stories/presentation/widgets/story_sticker.dart';

/// The user's own photo with the small "Bişirdim" card on it.
///
/// Instagram takes the photo and the card apart, so each has its own key to
/// take a picture from. Other apps get both as one picture.
class OwnPhotoStoryCard extends StatelessWidget {
  const new({
    required this.story,
    required this.languageCode,
    required this.photo,
    required this.photoKey,
    required this.stickerKey,
    super.key,
  });

  final CookedStory story;
  final String languageCode;
  final Uint8List photo;
  final GlobalKey photoKey;
  final GlobalKey stickerKey;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withNoTextScaling(
      child: DefaultTextStyle(
        style: AppStoryTypography.label.copyWith(color: AppColors.onDark),
        child: SizedBox.fromSize(
          size: StoryLayout.card,
          child: Stack(
            fit: .expand,
            children: [
              RepaintBoundary(
                key: photoKey,
                child: Image.memory(photo, fit: .cover, gaplessPlayback: true),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: StoryLayout.stickerTop,
                child: Center(child: _tiltedSticker()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tiltedSticker() {
    return RepaintBoundary(
      key: stickerKey,
      // Room for the tilted corners, or the picture would cut them off.
      child: Padding(
        padding: const .all(StoryLayout.stickerRoom),
        child: Transform.rotate(
          angle: StoryLayout.stickerTilt * math.pi / 180,
          child: StorySticker(story: story, languageCode: languageCode),
        ),
      ),
    );
  }
}
