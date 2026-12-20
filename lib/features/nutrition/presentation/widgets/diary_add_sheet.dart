import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/data/own_meal_summaries.dart';
import 'package:mise/features/nutrition/presentation/widgets/add_choice_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_add_choice.dart';
import 'package:mise/features/nutrition/presentation/widgets/light_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meals_on_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/sheet_grab.dart';

/// The Diary's Add button opens this sheet: from recipes, a new own meal,
/// or one of the saved ones (`design/screens/OwnMeal.dc.html`, screen 1).
/// Gives null when it was closed without a choice.
Future<DiaryAddChoice?> showDiaryAddSheet(BuildContext context) {
  return showLightSheet<DiaryAddChoice>(context, const DiaryAddSheet());
}

/// The sheet's content. Logging a saved meal happens here; every other
/// choice closes the sheet and goes back to the Diary.
class DiaryAddSheet extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final ownMeals = ref.watch(ownMealSummariesProvider).value ?? const [];
    final visible = [
      for (final summary in ownMeals)
        if (!summary.meal.isHidden) summary,
    ];
    final bottom = MediaQuery.paddingOf(context).bottom;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight:
            MediaQuery.sizeOf(context).height * OwnMealLayout.sheetMaxShare,
      ),
      child: SingleChildScrollView(
        padding: .fromLTRB(
          AppSpacing.screenSide,
          AppSpacing.gap10,
          AppSpacing.screenSide,
          AppSpacing.gap22 + bottom,
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisSize: .min,
          spacing: AppSpacing.gap8,
          children: [
            const SheetGrab(),
            Semantics(
              header: true,
              child: Text(texts.diaryAddTitle, style: AppTypography.h2),
            ),
            const SizedBox(height: AppSpacing.gap6),
            const _Choices(),
            if (visible.isNotEmpty)
              OwnMealsOnSheet(
                meals: visible,
                onOpen: (id) => navigator.pop(OpenOwnMeal(id)),
              ),
          ],
        ),
      ),
    );
  }
}

/// The two ways to add: from recipes, or a new own meal.
class _Choices extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final navigator = Navigator.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        RiseIn(
          child: AddChoiceRow(
            icon: Icons.explore_outlined,
            title: texts.diaryAddRecipes,
            text: texts.diaryAddRecipesText,
            onTap: () => navigator.pop(const AddFromRecipes()),
          ),
        ),
        RiseIn(
          order: 1,
          child: AddChoiceRow(
            icon: Icons.restaurant_outlined,
            title: texts.diaryAddOwn,
            text: texts.diaryAddOwnText,
            onTap: () => navigator.pop(const AddNewOwnMeal()),
          ),
        ),
      ],
    );
  }
}
