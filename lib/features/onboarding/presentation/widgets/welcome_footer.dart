import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/onboarding/presentation/widgets/welcome_button.dart';
import 'package:nush/features/onboarding/presentation/widgets/welcome_dots.dart';

/// The bottom of Welcome, which stays while the pages change: the page dots
/// and the main button.
class WelcomeFooter extends StatelessWidget {
  const new({
    required this.count,
    required this.openPage,
    required this.onTap,
    super.key,
  });

  final int count;
  final int openPage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final isLast = openPage == count - 1;

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSideWide,
        AppSpacing.gap8,
        AppSpacing.screenSideWide,
        AppSpacing.gap16,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap18,
        children: [
          WelcomeDots(count: count, openPage: openPage),
          WelcomeButton(
            label: isLast ? texts.welcomeStart : texts.welcomeNext,
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}
