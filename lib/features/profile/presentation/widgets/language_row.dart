import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_language.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/profile/presentation/widgets/language_switcher.dart';

/// One line: the word "Language" and the small AZ / RU / EN switch.
class LanguageRow extends StatelessWidget {
  const new({required this.selected, required this.onSelected, super.key});

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(
          child: Text(
            AppLocalizations.of(context).languageSwitchLabel,
            style: AppTypography.labelStrong,
          ),
        ),
        LanguageSwitcher(selected: selected, onSelected: onSelected),
      ],
    );
  }
}
