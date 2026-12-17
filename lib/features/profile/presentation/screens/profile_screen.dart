import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';

/// The Profile tab: favorites, pantry, goals and language. Not designed yet.
///
/// A placeholder with only the title until its screen task.
class ProfileScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).navProfile;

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
