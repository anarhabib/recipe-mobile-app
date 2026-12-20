import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/swipe_to_remove.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meals.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_add_choice.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_pick_row.dart';

/// "My meals" on the Add sheet. + writes one serving down and closes the
/// sheet, or, when [isPlanning], closes it to ask when to plan the meal. A
/// swipe to the left takes a meal off the list.
class OwnMealsOnSheet extends ConsumerWidget {
  const new({
    required this.meals,
    required this.onOpen,
    this.isPlanning = false,
    super.key,
  });

  final List<OwnMealSummary> meals;
  final ValueChanged<String> onOpen;
  final bool isPlanning;

  /// The choices above it rise first.
  static const _firstOrder = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final navigator = Navigator.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .only(top: AppSpacing.gap16, bottom: AppSpacing.gap10),
          child: Semantics(
            header: true,
            child: Text(texts.ownMealsTitle, style: AppTypography.titleSmall),
          ),
        ),
        for (final (index, summary) in meals.indexed)
          RiseIn(
            key: ValueKey(summary.meal.id),
            order: _firstOrder + index,
            child: SwipeToRemove(
              semanticLabel: texts.ownMealHide(summary.meal.name),
              onRemove: () =>
                  ref.read(ownMealsProvider.notifier).hide(summary.meal.id),
              gapBelow: AppSpacing.gap8,
              child: OwnMealPickRow(
                summary: summary,
                onOpen: () => onOpen(summary.meal.id),
                onLog: () async {
                  if (isPlanning) {
                    navigator.pop(PlanOwnMeal(summary.meal.id));

                    return;
                  }
                  await ref
                      .read(mealLogStoreProvider.notifier)
                      .logOwnNow(summary.meal.id);
                  if (navigator.mounted) navigator.pop();
                },
              ),
            ),
          ),
      ],
    );
  }
}
