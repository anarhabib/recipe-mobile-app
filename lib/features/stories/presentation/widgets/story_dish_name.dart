import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_story_typography.dart';
import 'package:nush/features/stories/presentation/widgets/story_layout.dart';

/// The dish in large bold letters. A long name gets the largest size where
/// no word is broken in two and the name keeps to
/// [StoryLayout.dishLines] lines.
class StoryDishName extends StatelessWidget {
  const new(this.name, {super.key});

  final String name;

  static double get _width => StoryLayout.card.width - StoryLayout.side * 2;

  TextStyle _styleFor(TextDirection direction) {
    final longestWord = name
        .split(' ')
        .reduce(
          (longest, word) => word.length > longest.length ? word : longest,
        );

    return StoryLayout.dishSizes
        .map((size) => AppStoryTypography.dish.copyWith(fontSize: size))
        .firstWhere(
          (style) =>
              _lines(longestWord, style, direction) == 1 &&
              _lines(name, style, direction) <= StoryLayout.dishLines,
          orElse: () => AppStoryTypography.dish.copyWith(
            fontSize: StoryLayout.dishSizes.last,
          ),
        );
  }

  int _lines(String text, TextStyle style, TextDirection direction) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: direction,
    )..layout(maxWidth: _width);
    final lines = painter.computeLineMetrics().length;
    painter.dispose();

    return lines;
  }

  @override
  Widget build(BuildContext context) {
    return Text(name, style: _styleFor(Directionality.of(context)));
  }
}
