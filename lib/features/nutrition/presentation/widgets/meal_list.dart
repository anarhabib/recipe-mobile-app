import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/swipe_to_remove.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';

/// The meals of one day, each removed with a swipe to the left. The rows
/// rise in one after another (animation 20). Give it a new `key` for another
/// day, and they play again.
class MealList extends StatelessWidget {
  const new({
    required this.meals,
    required this.languageCode,
    required this.onOpen,
    required this.onRemove,
    super.key,
  });

  final List<DiaryMeal> meals;
  final String languageCode;
  final ValueChanged<DiaryMeal> onOpen;
  final ValueChanged<DiaryMeal> onRemove;

  /// The same dish can be eaten twice, so its place among its equals is part
  /// of the key.
  Key _keyOf(int index) {
    final log = meals[index].log;
    final equalsBelow = meals.skip(index + 1).where((it) => it.log == log);

    return ValueKey((log, equalsBelow.length));
  }

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) return const RiseIn(child: _NoMeals());

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final (index, meal) in meals.indexed)
          RiseIn(
            key: _keyOf(index),
            order: index,
            child: SwipeToRemove(
              semanticLabel: AppLocalizations.of(context)
                  .diaryRemoveMeal(meal.recipe.title.resolve(languageCode)),
              onRemove: () => onRemove(meal),
              showsHint: index == 0,
              gapBelow: AppSpacing.gap8,
              child: MealRow(
                meal: meal,
                languageCode: languageCode,
                onOpen: () => onOpen(meal),
              ),
            ),
          ),
      ],
    );
  }
}

class _NoMeals extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(vertical: AppSpacing.gap22),
      child: Text(
        AppLocalizations.of(context).diaryNoMeals,
        textAlign: .center,
        style: AppTypography.body,
      ),
    );
  }
}
