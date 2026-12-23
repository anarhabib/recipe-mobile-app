import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/data/goal_days.dart';
import 'package:nush/features/nutrition/domain/entities/day_result.dart';
import 'package:nush/features/nutrition/presentation/providers/diary_state.dart';
import 'package:nush/features/nutrition/presentation/widgets/day_result_badge.dart';

/// Says in words what the marks on the week's dates mean: how the picked day
/// went, or what each mark stands for when that day has none. Takes no place
/// in a week without marks.
class DayResultNote extends ConsumerWidget {
  const new({required this.state, super.key});

  final DiaryState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(goalDaysProvider).value ?? const {};
    if (!state.week.any(results.containsKey)) return const SizedBox.shrink();

    final texts = AppLocalizations.of(context);
    final day = state.selectedDay;
    final result = results[day];
    final goal = ref.watch(dailyGoalsStoreProvider).of(.calories);

    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.gap6),
      child: BlurSwap(
        alignment: .centerLeft,
        child: Wrap(
          key: ValueKey((day, result)),
          spacing: AppSpacing.gap14,
          runSpacing: AppSpacing.gap6,
          children: result == null
              ? [
                  _Mark(result: .reached, text: texts.dayLegendReached),
                  _Mark(result: .missed, text: texts.dayLegendMissed),
                ]
              : [_Mark(result: result, text: _sentence(texts, result, goal))],
        ),
      ),
    );
  }

  String _sentence(AppLocalizations texts, DayResult result, int goal) {
    final eaten = state.eaten.calories;
    final kcal = eaten.round();

    return switch (result) {
      .reached => texts.dayNoteReached(kcal, goal),
      .missed when eaten > goal => texts.dayNoteOver(kcal, goal),
      .missed => texts.dayNoteUnder(kcal, goal),
    };
  }
}

/// The same tiny badge as on the date, with its meaning next to it.
class _Mark extends StatelessWidget {
  const new({required this.result, required this.text});

  final DayResult result;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: AppSpacing.gap6,
      children: [
        DayResultBadge(result: result),
        Flexible(child: Text(text, style: AppTypography.caption)),
      ],
    );
  }
}
