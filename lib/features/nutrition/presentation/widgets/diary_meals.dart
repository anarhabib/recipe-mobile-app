import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/nutrition/presentation/providers/diary_state.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_actions.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_list_title.dart';
import 'package:nush/features/nutrition/presentation/widgets/meal_list.dart';

/// The picked day's meals under their title.
class DiaryMeals extends StatelessWidget {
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
    final meals = state.meals;

    return Padding(
      padding: const .only(top: AppSpacing.gap18),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap10,
        children: [
          DiaryListTitle(
            title: AppLocalizations.of(context).diaryMeals,
            count: AppLocalizations.of(context).diaryMealCount(meals.length),
          ),
          MealList(
            key: ValueKey((state.weekOffset, state.selectedIndex)),
            meals: meals,
            languageCode: languageCode,
            onOpen: actions.openMeal,
            onRemove: actions.removeMeal,
          ),
        ],
      ),
    );
  }
}
