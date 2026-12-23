import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';

/// What the user can do with their own photo of a cooked dish.
enum CookedChoice { change, remove }

/// The menu of the user's own photo. Without [canChange], the recipe is no
/// longer shared and the photo can only be removed. Gives null when the user
/// picks nothing.
Future<CookedChoice?> showCookedMenu(
  BuildContext context, {
  required bool canChange,
}) {
  return showLightSheet(context, CookedMenuSheet(canChange: canChange));
}

class CookedMenuSheet extends StatelessWidget {
  const new({required this.canChange, super.key});

  final bool canChange;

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
          SectionTitle(texts.cookedPhotoMine),
          if (canChange)
            AddChoiceRow(
              icon: Icons.photo_camera_outlined,
              title: texts.ownRecipePhotoChangeLabel,
              text: texts.cookedChangeMore,
              onTap: () => Navigator.of(context).pop(CookedChoice.change),
            ),
          AddChoiceRow(
            icon: Icons.delete_outline_rounded,
            title: texts.cookedRemove,
            text: texts.cookedRemoveMore,
            onTap: () => Navigator.of(context).pop(CookedChoice.remove),
          ),
        ],
      ),
    );
  }
}
