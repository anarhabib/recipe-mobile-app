import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/nush_badge.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/onboarding/presentation/widgets/language_switch.dart';

/// The top of Welcome, white over the photo: the logo, the language switch
/// and Skip.
class WelcomeTopBar extends StatelessWidget {
  const new({required this.onSkip, super.key});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
      child: Row(
        children: [
          const NushBadge(),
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
                style: AppTypography.labelStrong.copyWith(
                  color: colors.surface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
