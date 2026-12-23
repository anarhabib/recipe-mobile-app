import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/own_recipes/data/own_photo_maker.dart';

/// Asks where the photo comes from. Gives null when the sheet was closed.
Future<OwnPhotoOrigin?> showPhotoOriginSheet(BuildContext context) {
  return showLightSheet<OwnPhotoOrigin>(context, const PhotoOriginSheet());
}

class PhotoOriginSheet extends StatelessWidget {
  const new({super.key});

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
          SectionTitle(texts.ownRecipePhotoTitle),
          AddChoiceRow(
            icon: Icons.photo_camera_outlined,
            title: texts.ownRecipePhotoCamera,
            text: texts.ownRecipePhotoCameraMore,
            onTap: () => Navigator.of(context).pop(OwnPhotoOrigin.camera),
          ),
          AddChoiceRow(
            icon: Icons.photo_library_outlined,
            title: texts.ownRecipePhotoGallery,
            text: texts.ownRecipePhotoGalleryMore,
            onTap: () => Navigator.of(context).pop(OwnPhotoOrigin.gallery),
          ),
        ],
      ),
    );
  }
}
