import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/plus_mark.dart';
import 'package:mise/core/widgets/section_title.dart';

/// "Week menu" with the Plus mark, on the Diary's card and on the sheet.
class WeekMenuHeading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: SectionTitle(AppLocalizations.of(context).weekMenuTitle),
        ),
        const PlusMark(),
      ],
    );
  }
}
