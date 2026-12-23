import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/nutrition/presentation/providers/diary_state.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_actions.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_list_title.dart';
import 'package:nush/features/nutrition/presentation/widgets/plan_list.dart';

/// The picked day's planned meals under their title. Today's can be
/// marked as eaten.
class PlanSection extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.actions,
    super.key,
  });

  final DiaryState state;
  final String languageCode;
  final DiaryActions actions;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final plans = state.plans;

    return Padding(
      padding: const .only(top: AppSpacing.gap18),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap10,
        children: [
          DiaryListTitle(
            title: texts.diaryPlans,
            count: texts.diaryPlanCount(plans.length),
          ),
          PlanList(
            key: ValueKey(('plans', state.weekOffset, state.selectedIndex)),
            plans: plans,
            isToday: state.selectedDay == state.today,
            languageCode: languageCode,
            // Today's plan rises after the meals above it.
            firstOrder: state.isAhead ? 0 : state.meals.length,
            onOpen: actions.openMeal,
            onRemove: actions.removePlan,
            onAte: actions.eatPlanned,
          ),
        ],
      ),
    );
  }
}
