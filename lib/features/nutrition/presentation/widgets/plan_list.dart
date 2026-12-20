import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/swipe_to_remove.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/widgets/ate_it_button.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';

/// The meals planned on one day, each removed with a swipe to the left.
/// Today's have an "Ate it" button. Give it a new `key` for another day,
/// and the rows rise in again.
class PlanList extends StatelessWidget {
  const new({
    required this.plans,
    required this.isToday,
    required this.languageCode,
    required this.onOpen,
    required this.onRemove,
    required this.onAte,
    this.firstOrder = 0,
    super.key,
  });

  final List<DiaryMeal> plans;
  final bool isToday;
  final String languageCode;
  final ValueChanged<DiaryMeal> onOpen;
  final ValueChanged<DiaryMeal> onRemove;
  final ValueChanged<DiaryMeal> onAte;

  /// Where the rows come in the page's entrance order.
  final int firstOrder;

  /// The same dish can be planned twice, so its place among its equals is
  /// part of the key.
  Key _keyOf(int index) {
    final log = plans[index].log;
    final equalsBelow = plans.skip(index + 1).where((it) => it.log == log);

    return ValueKey(('plan', log, equalsBelow.length));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    if (plans.isEmpty) return const RiseIn(child: _NoPlans());

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final (index, plan) in plans.indexed)
          RiseIn(
            key: _keyOf(index),
            order: firstOrder + index,
            child: SwipeToRemove(
              semanticLabel: texts.diaryRemovePlan(plan.nameIn(languageCode)),
              onRemove: () => onRemove(plan),
              gapBelow: AppSpacing.gap8,
              child: MealRow(
                meal: plan,
                languageCode: languageCode,
                isPlanned: true,
                onOpen: () => onOpen(plan),
                trailing: isToday
                    ? AteItButton(
                        dish: plan.nameIn(languageCode),
                        onTap: () => onAte(plan),
                      )
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}

class _NoPlans extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(vertical: AppSpacing.gap22),
      child: Text(
        AppLocalizations.of(context).diaryNoPlans,
        textAlign: .center,
        style: AppTypography.body,
      ),
    );
  }
}
