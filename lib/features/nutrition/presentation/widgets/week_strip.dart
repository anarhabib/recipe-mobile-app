import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/sliding_pill_selector.dart';
import 'package:mise/features/nutrition/data/goal_days.dart';
import 'package:mise/features/nutrition/domain/entities/day_result.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';

/// The seven days of the week, with an ink pill that slides to the picked
/// one (animation 17). With own goals, each day shows how it went.
class WeekStrip extends ConsumerWidget {
  const new({
    required this.week,
    required this.selectedIndex,
    required this.languageCode,
    required this.onSelected,
    this.plannedDays = const {},
    super.key,
  });

  /// The days with a planned meal get a dot.
  final Set<DateTime> plannedDays;

  final List<DateTime> week;
  final int selectedIndex;
  final String languageCode;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final results = ref.watch(goalDaysProvider).value ?? const {};
    final fullDate = DateFormat.MMMMEEEEd(languageCode);

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: texts.diaryWeek,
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
            labelOf: (index) => [
              fullDate.format(week[index]),
              ?_resultText(texts, results[week[index]]),
              if (plannedDays.contains(week[index])) texts.diaryHasPlan,
            ].join(', '),
            itemBuilder: (context, index, isSelected) => WeekDay(
              date: week[index],
              isSelected: isSelected,
              languageCode: languageCode,
              result: results[week[index]],
              hasPlan: plannedDays.contains(week[index]),
            ),
          ),
        ),
      ),
    );
  }

  static String? _resultText(AppLocalizations texts, DayResult? result) {
    return switch (result) {
      .reached => texts.dayReached,
      .missed => texts.dayMissed,
      null => null,
    };
  }
}
