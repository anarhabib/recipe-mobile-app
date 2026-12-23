import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/sliding_pill_selector.dart';
import 'package:nush/features/profile/presentation/widgets/language_option.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// The app's languages in a small glass capsule, with an ink pill that
/// slides to the picked one (animation 17).
///
/// The capsule is 36 px tall, but each language can be tapped in 48 px.
class LanguageSwitcher extends StatelessWidget {
  const new({required this.selected, required this.onSelected, super.key});

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context) {
    const languages = AppLanguage.values;
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: AppLocalizations.of(context).languageSwitchLabel,
      child: SizedBox(
        width: AppSpacing.tapTarget * languages.length,
        height: AppSpacing.tapTarget,
        child: Stack(
          alignment: .center,
          children: [
            GlassSurface(
              borderRadius: AppRadii.pill,
              fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
              // Blurring the smooth gradient behind it would change nothing.
              blurred: false,
              child: const SizedBox(
                width: double.infinity,
                height: ProfileLayout.languageHeight,
              ),
            ),
            SlidingPillSelector(
              itemCount: languages.length,
              selectedIndex: selected.index,
              onSelected: (index) => onSelected(languages[index]),
              pillColor: colors.inverseSurface,
              pillRadius: AppRadii.pill,
              pillMargin: ProfileLayout.languagePillMargin,
              labelOf: (index) => languages[index].nativeName,
              itemBuilder: (context, index, isSelected) => LanguageOption(
                language: languages[index],
                isSelected: isSelected,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
