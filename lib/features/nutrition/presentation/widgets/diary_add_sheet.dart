import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/capitalize_first.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/add_choice_row.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/features/nutrition/data/own_meal_summaries.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_add_choice.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meals_on_sheet.dart';

/// The Diary's Add button opens this sheet: from recipes, a new own meal,
/// or one of the saved ones (`design/screens/OwnMeal.dc.html`, screen 1).
/// With [planDay] it plans for that day (`Planner.dc.html`, screen 4).
/// Gives null when it was closed without a choice.
Future<DiaryAddChoice?> showDiaryAddSheet(
  BuildContext context, {
  DateTime? planDay,
}) {
  return showLightSheet<DiaryAddChoice>(
    context,
    DiaryAddSheet(planDay: planDay),
  );
}

/// The sheet's content. Logging a saved meal happens here; every other
/// choice closes the sheet and goes back to the Diary.
class DiaryAddSheet extends ConsumerWidget {
  const new({this.planDay, super.key});

  /// The coming day being planned, or null to log what was eaten.
  final DateTime? planDay;

  String _title(AppLocalizations texts, String languageCode) {
    final day = planDay;
    if (day == null) return texts.diaryAddTitle;

    final weekday = DateFormat.EEEE(languageCode).format(day);

    return texts.diaryAddPlanTitle(capitalizeFirst(weekday, languageCode));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final navigator = Navigator.of(context);
    final ownMeals = ref.watch(ownMealSummariesProvider).value ?? const [];
    final visible = [
      for (final summary in ownMeals)
        if (!summary.meal.isHidden) summary,
    ];
    final canPhoto = ref.watch(
      featureFlagsProvider.select((flags) => flags.isOn(Feature.platePhoto)),
    );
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
              child: Text(_title(texts, languageCode), style: AppTypography.h2),
            ),
            const SizedBox(height: AppSpacing.gap6),
            _Choices(isToday: planDay == null, canPhoto: canPhoto),
            if (visible.isNotEmpty)
              OwnMealsOnSheet(
                meals: visible,
                isPlanning: planDay != null,
                onOpen: (id) => navigator.pop(OpenOwnMeal(id)),
              ),
          ],
        ),
      ),
    );
  }
}

/// The ways to add: from recipes, a snack, a new own meal, or a photo.
class _Choices extends StatelessWidget {
  const new({required this.isToday, required this.canPhoto});

  /// Snacks and photos are of what was eaten, so planning has neither.
  final bool isToday;
  final bool canPhoto;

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
        if (isToday)
          RiseIn(
            order: 1,
            child: AddChoiceRow(
              icon: Icons.eco_outlined,
              title: texts.diaryAddSnack,
              text: texts.diaryAddSnackText,
              onTap: () => navigator.pop(const AddSnack()),
            ),
          ),
        RiseIn(
          order: 2,
          child: AddChoiceRow(
            icon: Icons.restaurant_outlined,
            title: texts.diaryAddOwn,
            text: texts.diaryAddOwnText,
            onTap: () => navigator.pop(const AddNewOwnMeal()),
          ),
        ),
        if (isToday && canPhoto)
          RiseIn(
            order: 3,
            child: AddChoiceRow(
              icon: Icons.photo_camera_outlined,
              title: texts.diaryAddPhoto,
              text: texts.diaryAddPhotoText,
              isPlus: true,
              onTap: () => navigator.pop(const AddFromPhoto()),
            ),
          ),
      ],
    );
  }
}
