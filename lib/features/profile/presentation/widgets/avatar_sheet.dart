import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/add_choice_row.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/sheet_grab.dart';

/// What to do with the profile photo.
enum AvatarChoice { camera, gallery, remove }

/// Asks where the profile photo comes from, or whether it goes away. Gives
/// null when the sheet was closed.
Future<AvatarChoice?> showAvatarSheet(
  BuildContext context, {
  required bool canRemove,
}) {
  return showLightSheet(context, AvatarSheet(canRemove: canRemove));
}

class AvatarSheet extends StatelessWidget {
  const new({required this.canRemove, super.key});

  /// Whether the user has picked a photo before.
  final bool canRemove;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    void pick(AvatarChoice choice) => Navigator.of(context).pop(choice);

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
          SectionTitle(texts.avatarTitle),
          AddChoiceRow(
            icon: Icons.photo_camera_outlined,
            title: texts.ownRecipePhotoCamera,
            text: texts.ownRecipePhotoCameraMore,
            onTap: () => pick(.camera),
          ),
          AddChoiceRow(
            icon: Icons.photo_library_outlined,
            title: texts.ownRecipePhotoGallery,
            text: texts.ownRecipePhotoGalleryMore,
            onTap: () => pick(.gallery),
          ),
          if (canRemove)
            AddChoiceRow(
              icon: Icons.delete_outline_rounded,
              title: texts.avatarRemove,
              text: texts.avatarRemoveMore,
              onTap: () => pick(.remove),
            ),
        ],
      ),
    );
  }
}
