import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/capitalize_first.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_add_button.dart';

/// The picked day's date, the screen's title and the Add button.
class DiaryHeader extends StatelessWidget {
  const new({
    required this.date,
    required this.languageCode,
    required this.onAdd,
    this.isPlanning = false,
    super.key,
  });

  final DateTime date;
  final String languageCode;
  final VoidCallback onAdd;

  /// A coming day is picked, so Add plans.
  final bool isPlanning;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.screenSide),
        child: Row(
          crossAxisAlignment: .end,
          spacing: AppSpacing.gap12,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                spacing: AppSpacing.gap6,
                children: [
                  // Ink, not muted: the saffron glow is behind it.
                  Text(
                    capitalizeFirst(
                      DateFormat.MMMMEEEEd(languageCode).format(date),
                      languageCode,
                    ),
                    style: AppTypography.caption,
                  ),
                  Semantics(
                    header: true,
                    child: Text(
                      AppLocalizations.of(context).diaryTitle,
                      style: AppTypography.h1,
                    ),
                  ),
                ],
              ),
            ),
            DiaryAddButton(onTap: onAdd, isPlanning: isPlanning),
          ],
        ),
      ),
    );
  }
}
