import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';

/// The menu of somebody else's profile. Gives true when the user wants to
/// block them.
Future<bool> askToBlock(BuildContext context, String handle) async {
  final wants = await showLightSheet<bool>(context, BlockSheet(handle: handle));

  return wants ?? false;
}

class BlockSheet extends StatelessWidget {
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
            icon: Icons.block_rounded,
            title: texts.authorBlock,
            text: texts.authorBlockText,
            onTap: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}
