import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_story_typography.dart';
import 'package:mise/core/widgets/light_theme_scope.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// What every story card stands on: 360 × 640, whatever the phone, because
/// it is saved as a picture. The phone's text size and dark mode don't
/// change it either.
class StoryCardFrame extends StatelessWidget {
  const new({
    required this.background,
    required this.textColor,
    required this.child,
    super.key,
  });

  final Color background;
  final Color textColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withNoTextScaling(
      child: LightThemeScope(
        child: DefaultTextStyle(
          style: AppStoryTypography.label.copyWith(color: textColor),
          child: SizedBox.fromSize(
            size: StoryLayout.card,
            child: ColoredBox(color: background, child: child),
          ),
        ),
      ),
    );
  }
}
