import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// A list's title with its count at the end, such as "Meals · 2 entries".
class DiaryListTitle extends StatelessWidget {
  const new({required this.title, required this.count, super.key});

  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Lines the texts up with the header above the cards.
      padding: const .symmetric(
        horizontal: AppSpacing.screenSide - DiaryLayout.cardSide,
      ),
      child: Row(
        crossAxisAlignment: .baseline,
        textBaseline: .alphabetic,
        children: [
          Expanded(child: SectionTitle(title)),
          Text(count, style: AppTypography.caption),
        ],
      ),
    );
  }
}
