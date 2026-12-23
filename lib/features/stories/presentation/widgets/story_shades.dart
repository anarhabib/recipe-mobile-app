import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The dark shades at the top and bottom of a story photo, so the white
/// text on it stays readable on every dish.
class StoryShades extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const shade = AppColors.ink;

    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: StoryLayout.topShade,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                colors: [
                  shade.withValues(alpha: StoryLayout.topShadeAlpha),
                  shade.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: StoryLayout.bottomShade,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                stops: StoryLayout.bottomShadeStops,
                colors: [
                  for (final alpha in StoryLayout.bottomShadeAlphas)
                    shade.withValues(alpha: alpha),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
