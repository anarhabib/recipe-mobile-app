import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/onboarding/presentation/widgets/language_switch.dart';
import 'package:mise/features/onboarding/presentation/widgets/mise_logo.dart';

/// The top of Welcome: the logo, the language switch and Skip.
class WelcomeTopBar extends StatelessWidget {
  const new({required this.onSkip, super.key});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // The logo's dot is tomato, as designed. It is a drawing, not text to
    // read, so the contrast rule for text doesn't apply.
    return Row(
      children: [
        MiseLogo(
          style: AppTypography.logo,
          dotColor: AppPalette.of(context).tomato,
        ),
        const Spacer(),
        const LanguageSwitch(),
        const SizedBox(width: AppSpacing.gap8),
        Pressable(
          onTap: onSkip,
          child: Container(
            constraints: const BoxConstraints(
              minWidth: AppSpacing.tapTarget,
              minHeight: AppSpacing.tapTarget,
            ),
            alignment: .center,
            child: Text(
              AppLocalizations.of(context).welcomeSkip,
              style: AppTypography.labelStrong.copyWith(color: colors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
