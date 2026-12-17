import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_language.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The AZ / RU / EN switch. Tapping a language changes the whole app at once.
class LanguageSwitch extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(appLocaleProvider).languageCode;

    return Semantics(
      label: AppLocalizations.of(context).languageSwitchLabel,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: AppRadii.pill,
          boxShadow: AppShadows.small,
        ),
        child: Row(
          mainAxisSize: .min,
          children: [
            for (final language in AppLanguage.values)
              _LanguageOption(
                language: language,
                isSelected: language.name == current,
                onTap: () =>
                    ref.read(appLocaleProvider.notifier).choose(language),
              ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const new({
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // A screen reader says the language's own name, not "AZ".
    return Semantics(
      button: true,
      selected: isSelected,
      inMutuallyExclusiveGroup: true,
      label: language.nativeName,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.tapTarget,
            minHeight: AppSpacing.tapTarget,
          ),
          alignment: .center,
          decoration: BoxDecoration(
            color: isSelected ? colors.primaryContainer : null,
            borderRadius: AppRadii.pill,
          ),
          child: Text(
            language.shortLabel,
            style: AppTypography.captionStrong.copyWith(
              color: isSelected
                  ? colors.onPrimaryContainer
                  : colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
