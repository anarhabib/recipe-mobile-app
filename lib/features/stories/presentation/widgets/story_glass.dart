import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';

/// A dark glass pill on a story card's photo, with a faint light edge.
///
/// It doesn't blur: the saved picture must look the same on every phone.
class StoryGlass extends StatelessWidget {
  const new({required this.height, required this.child, super.key});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppGlass.darkCard.withValues(alpha: StoryLayout.glassAlpha),
        borderRadius: AppRadii.pill,
        border: Border.all(
          color: AppColors.onDark.withValues(alpha: AppGlass.darkBorder),
        ),
      ),
      child: child,
    );
  }
}
