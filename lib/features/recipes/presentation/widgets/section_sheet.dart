import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/features/profile/presentation/widgets/food_preferences_row.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_section_group.dart';
import 'package:nush/features/recipes/presentation/widgets/meal_section_group.dart';

/// What was picked in the sheet. `kitchenId` is set for a world kitchen.
typedef SectionChoice = ({MealCategory category, String? kitchenId});

/// Every section of Discover, from below. Gives what was picked, or null.
Future<SectionChoice?> showSectionSheet(
  BuildContext context, {
  required DiscoverState state,
  required String languageCode,
}) {
  return showLightSheet<SectionChoice>(
    context,
    SectionSheet(state: state, languageCode: languageCode),
    isOverTabs: true,
  );
}

/// The sections in groups: the user's own, the kinds of dish and the world
/// kitchens. A new section or kitchen is one more circle here.
class SectionSheet extends StatelessWidget {
  const new({required this.state, required this.languageCode, super.key});

  static const List<MealCategory> _own = [
    MealCategory.pantry,
    MealCategory.goals,
    MealCategory.friends,
  ];

  final DiscoverState state;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final offered = state.offeredCategories;
    void pick(SectionChoice choice) => Navigator.of(context).pop(choice);

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap12,
        AppSpacing.screenSide,
        MediaQuery.paddingOf(context).bottom + AppSpacing.gap18,
      ),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap16,
        children: [
          const SheetGrab(),
          Text(texts.sectionsTitle, style: AppTypography.h2),
          const RiseIn(child: FoodPreferencesRow(closesSheet: true)),
          RiseIn(
            child: MealSectionGroup(
              title: texts.sectionsForYou,
              categories: _own.where(offered.contains).toList(),
              state: state,
              onSelected: pick,
            ),
          ),
          RiseIn(
            order: 1,
            child: MealSectionGroup(
              title: texts.sectionsTypes,
              categories: [
                for (final category in offered)
                  if (!_own.contains(category) && category != .kitchens)
                    category,
              ],
              state: state,
              onSelected: pick,
            ),
          ),
          RiseIn(
            order: 2,
            child: KitchenSectionGroup(
              state: state,
              languageCode: languageCode,
              onSelected: pick,
            ),
          ),
        ],
      ),
    );
  }
}
