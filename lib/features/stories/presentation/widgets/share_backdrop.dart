import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/widgets/catalog_photo.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// The cooked dish's photo, blurred and dimmed, behind the share sheet.
class ShareBackdrop extends StatelessWidget {
  const new({required this.photo, super.key});

  /// Null shows only the dark background.
  final String? photo;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ink,
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(
          sigmaX: StoryLayout.backdropBlur,
          sigmaY: StoryLayout.backdropBlur,
        ),
        child: Stack(
          fit: .expand,
          children: [
            CatalogPhoto(file: photo, standIn: CatalogPhoto.nothing),
            ColoredBox(
              color: AppColors.ink.withValues(alpha: StoryLayout.backdropDim),
            ),
          ],
        ),
      ),
    );
  }
}
