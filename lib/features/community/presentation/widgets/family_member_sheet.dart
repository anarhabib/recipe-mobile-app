import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/community/domain/entities/person.dart';

/// What the owner can do with somebody in the family.
enum FamilyMemberChoice { profile, remove }

/// The owner's menu of a member. Gives null when nothing was picked.
Future<FamilyMemberChoice?> showFamilyMemberSheet(
  BuildContext context,
  Person person,
) {
  return showLightSheet(context, FamilyMemberSheet(person: person));
}

class FamilyMemberSheet extends StatelessWidget {
  const new({required this.person, super.key});

  final Person person;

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
          SectionTitle(person.title),
          AddChoiceRow(
            icon: Icons.person_outline_rounded,
            title: texts.familySeeProfile,
            text: texts.familySeeProfileText,
            onTap: () => Navigator.of(context).pop(FamilyMemberChoice.profile),
          ),
          AddChoiceRow(
            icon: Icons.person_remove_outlined,
            title: texts.familyRemove,
            text: texts.familyRemoveText,
            onTap: () => Navigator.of(context).pop(FamilyMemberChoice.remove),
          ),
        ],
      ),
    );
  }
}
