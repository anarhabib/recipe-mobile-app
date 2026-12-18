import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_rise.dart';
import 'package:mise/features/nutrition/domain/entities/diary_meal.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';

/// The meals of one day. The rows blur in one after another (animation 20).
/// Give it a new `key` for another day, and they play again.
class MealList extends StatelessWidget {
  const new({
    required this.meals,
    required this.languageCode,
    required this.onRemove,
    super.key,
  });

  final List<DiaryMeal> meals;
  final String languageCode;
  final ValueChanged<DiaryMeal> onRemove;

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) return const _MealRise(order: 0, child: _NoMeals());

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        for (final (index, meal) in meals.indexed)
          _MealRise(
            order: index,
            child: MealRow(
              meal: meal,
              languageCode: languageCode,
              onRemove: () => onRemove(meal),
            ),
          ),
      ],
    );
  }
}

class _MealRise extends StatelessWidget {
  const new({required this.order, required this.child});

  final int order;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlurRise(
      duration: AppDurations.mealSwap,
      delay: AppDurations.mealStagger * order,
      distance: DiaryLayout.mealRise,
      child: child,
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
