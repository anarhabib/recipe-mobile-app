import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/features/stories/domain/entities/recipe_story.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The recipe's first ingredients on one line, and "+6" for the rest. Long
/// names leave room for fewer of them, so the photo above keeps its size.
class RecipeStoryChips extends StatelessWidget {
  const new({required this.story, required this.languageCode, super.key});

  final RecipeStory story;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final names = [
      for (final name in story.ingredients) name.resolve(languageCode),
    ];

    return LayoutBuilder(
      builder: (context, box) {
        final shown = _fitting(names, box.maxWidth, Directionality.of(context));
        final more = story.moreIngredients + names.length - shown;

        return Row(
          spacing: AppSpacing.gap6,
          children: [
            // Only a name too long for the whole line is cut.
            if (shown == 1)
              Flexible(child: _Chip(names.first))
            else
              for (final name in names.take(shown)) _Chip(name),
            if (more > 0) _Chip('+$more', isDark: true),
          ],
        );
      },
    );
  }

  /// How many of [names] fit in [width] next to the count: at least one.
  int _fitting(List<String> names, double width, TextDirection direction) {
    var left = width - _Chip.widthOf(_widestCount, direction);

    for (final (index, name) in names.indexed) {
      left -= _Chip.widthOf(name, direction) + AppSpacing.gap6;
      if (left < 0) return math.max(index, 1);
    }

    return names.length;
  }

  static const _widestCount = '+88';
}

class _Chip extends StatelessWidget {
  const new(this.text, {this.isDark = false});

  final String text;
  final bool isDark;

  static const TextStyle _style = AppStoryTypography.stickerNumbers;

  /// How wide a chip with [text] is, with its padding and border.
  static double widthOf(String text, TextDirection direction) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: _style),
      textDirection: direction,
    )..layout();
    final width = painter.width + (AppSpacing.gap10 + AppGlass.lineWidth) * 2;
    painter.dispose();

    return width.ceilToDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: StoryLayout.chip,
      padding: const .symmetric(horizontal: AppSpacing.gap10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.ink : AppColors.background,
        borderRadius: AppRadii.pill,
        border: Border.all(color: isDark ? AppColors.ink : AppColors.line),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          text,
          maxLines: 1,
          overflow: .ellipsis,
          style: _style.copyWith(
            color: isDark ? AppColors.onDark : AppColors.ink,
            fontWeight: isDark ? FontWeight.w600 : null,
          ),
        ),
      ),
    );
  }
}
