import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/recipe_labels.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/section_button.dart';
import 'package:nush/features/recipes/presentation/widgets/section_picture.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';

/// The [SectionButton] of what [state] shows. It opens the sheet and reports
/// what was picked there.
class OpenSectionsButton extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onSelected,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<SectionChoice> onSelected;

  Future<void> _open(BuildContext context) async {
    final choice = await showSectionSheet(
      context,
      state: state,
      languageCode: languageCode,
    );

    if (choice != null && context.mounted) onSelected(choice);
  }

  @override
  Widget build(BuildContext context) {
    final category = state.category;
    final kitchen = category == .kitchens ? state.selectedKitchen : null;
    final cover = kitchen == null
        ? state.coverOf(category)
        : state.kitchenCoverOf(kitchen.id);

    return SectionButton(
      label:
          kitchen?.shortName.resolve(languageCode) ??
          RecipeLabels.mealCategory(AppLocalizations.of(context), category),
      picture: SectionPicture(
        category: category,
        cover: cover,
        size: SectionButton.pictureSize,
      ),
      onTap: () => unawaited(_open(context)),
    );
  }
}
