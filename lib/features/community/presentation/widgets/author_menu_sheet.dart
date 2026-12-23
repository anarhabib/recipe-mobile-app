import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/add_choice_row.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/sheet_grab.dart';

/// What can be done about somebody.
enum AuthorChoice { report, block }

/// The menu of somebody else's profile. Gives null when the user picks
/// nothing.
Future<AuthorChoice?> showAuthorMenu(BuildContext context, String handle) {
  return showLightSheet(context, AuthorMenuSheet(handle: handle));
}

class AuthorMenuSheet extends StatelessWidget {
  const new({required this.handle, super.key});

  final String handle;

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
          SectionTitle('@$handle'),
          AddChoiceRow(
            icon: Icons.flag_outlined,
            title: texts.report,
            text: texts.reportProfileText,
            onTap: () => Navigator.of(context).pop(AuthorChoice.report),
          ),
          AddChoiceRow(
            icon: Icons.block_rounded,
            title: texts.authorBlock,
            text: texts.authorBlockText,
            onTap: () => Navigator.of(context).pop(AuthorChoice.block),
          ),
        ],
      ),
    );
  }
}
