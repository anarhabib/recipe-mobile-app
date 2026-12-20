import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/account_problem.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// What went wrong, above the button. Screen readers say it at once.
class AccountProblemNote extends StatelessWidget {
  const new({required this.problem, super.key});

  final AccountProblem problem;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      key: ValueKey(problem),
      child: Semantics(
        liveRegion: true,
        child: Row(
          spacing: AppSpacing.gap10,
          children: [
            // Only the icon is red: red text is too pale on our background.
            Icon(
              Icons.error_outline_rounded,
              size: ProfileLayout.fieldIcon,
              color: AppPalette.of(context).tomato,
            ),
            Expanded(
              child: Text(
                textOf(problem, AppLocalizations.of(context)),
                style: AppTypography.label,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String textOf(AccountProblem problem, AppLocalizations texts) {
    return switch (problem) {
      .badEmail => texts.problemBadEmail,
      .shortPassword => texts.problemShortPassword,
      .wrongLogin => texts.problemWrongLogin,
      .emailNotConfirmed => texts.problemNotConfirmed,
      .emailTaken => texts.problemEmailTaken,
      .emailNotAllowed => texts.problemEmailNotAllowed,
      .weakPassword => texts.problemWeakPassword,
      .samePassword => texts.problemSamePassword,
      .badHandle => texts.problemBadHandle,
      .handleTaken => texts.problemHandleTaken,
      .tooManyTries => texts.problemTooMany,
      .linkExpired => texts.problemLinkExpired,
      .offline => texts.problemOffline,
      .unknown => texts.problemUnknown,
    };
  }
}
