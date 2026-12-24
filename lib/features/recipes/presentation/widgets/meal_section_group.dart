import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/section_group.dart';
import 'package:nush/features/recipes/presentation/widgets/section_picture.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';
import 'package:nush/features/recipes/presentation/widgets/section_tile.dart';

/// A group of the sheet with meal categories.
class MealSectionGroup extends StatelessWidget {
  const new({
    required this.title,
    required this.categories,
    required this.state,
    required this.onSelected,
    super.key,
  });

  final String title;
  final List<MealCategory> categories;
  final DiscoverState state;
  final ValueChanged<SectionChoice> onSelected;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return SectionGroup(
      title: title,
      tiles: [
        for (final category in categories)
          SectionTile(
            label: RecipeLabels.mealCategory(texts, category),
            picture: SectionPicture(
              category: category,
              cover: state.coverOf(category),
              size: SectionTile.pictureSize,
            ),
            isSelected: category == state.category,
            onTap: () => onSelected((category: category, kitchenId: null)),
          ),
      ],
    );
  }
}
