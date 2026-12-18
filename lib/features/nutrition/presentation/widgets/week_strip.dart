import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/sliding_pill_selector.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

/// The seven days of the week, with an ink pill that slides to the picked
/// one (animation 17).
class WeekStrip extends StatelessWidget {
  const new({
    required this.week,
    required this.selectedIndex,
    required this.languageCode,
    required this.onSelected,
    super.key,
  });

  final List<DateTime> week;
  final int selectedIndex;
  final String languageCode;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final fullDate = DateFormat.MMMMEEEEd(languageCode);

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: AppLocalizations.of(context).diaryWeek,
      child: GlassSurface(
        borderRadius: DiaryLayout.weekRadius,
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        // Blurring the smooth gradient behind it would change nothing.
        blurred: false,
        child: Padding(
          padding: const .all(DiaryLayout.weekInset),
          child: SlidingPillSelector(
            itemCount: week.length,
            selectedIndex: selectedIndex,
            onSelected: onSelected,
            pillColor: colors.inverseSurface,
            pillRadius: DiaryLayout.dayRadius,
            labelOf: (index) => fullDate.format(week[index]),
            itemBuilder: (context, index, isSelected) => WeekDay(
              date: week[index],
              isSelected: isSelected,
              languageCode: languageCode,
            ),
          ),
        ),
      ),
    );
  }
}
