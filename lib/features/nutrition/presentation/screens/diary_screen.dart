import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// The Diary tab: meals and nutrition rings. Task 2.13 builds it.
///
/// A placeholder with only the title until its screen task.
class DiaryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).navDiary;

    return SafeArea(
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.screenSide,
          AppSpacing.screenTop,
          AppSpacing.screenSide,
          0,
        ),
        child: Align(
          alignment: .topLeft,
          child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
        ),
      ),
    );
  }
}
