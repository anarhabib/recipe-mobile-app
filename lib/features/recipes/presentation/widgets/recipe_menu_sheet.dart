import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/sheet_grab.dart';

/// What can be done with somebody else's recipe.
enum RecipeChoice { remix, share, report }

/// The menu of a recipe. Gives null when the user picks nothing.
Future<RecipeChoice?> showRecipeMenu(
  BuildContext context,
  List<RecipeChoice> choices,
) {
  return showLightSheet(context, RecipeMenuSheet(choices: choices));
}

class RecipeMenuSheet extends StatelessWidget {
  const new({required this.choices, super.key});

  final List<RecipeChoice> choices;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap10,
        children: [
          const SheetGrab(),
          for (final choice in choices)
            AddChoiceRow(
              icon: switch (choice) {
                .remix => Icons.shuffle_rounded,
                .share => Icons.share_outlined,
                .report => Icons.flag_outlined,
              },
              title: switch (choice) {
                .remix => texts.remix,
                .share => texts.shareRecipe,
                .report => texts.report,
              },
              text: switch (choice) {
                .remix => texts.remixText,
                .share => texts.shareRecipeText,
                .report => texts.reportRecipeText,
              },
              onTap: () => Navigator.of(context).pop(choice),
            ),
        ],
      ),
    );
  }
}
