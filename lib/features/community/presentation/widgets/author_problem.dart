import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/ink_pill_button.dart';
import 'package:nush/core/widgets/rise_in.dart';

/// In place of a profile that doesn't exist or couldn't be loaded.
class AuthorProblem extends StatelessWidget {
  const new({required this.isNotFound, required this.onRetry, super.key});

  final bool isNotFound;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return RiseIn(
      child: Column(
        spacing: AppSpacing.gap18,
        children: [
          Text(
            isNotFound ? texts.authorNotFound : texts.friendsLoadFailed,
            textAlign: .center,
            style: AppTypography.body,
          ),
          if (!isNotFound) InkPillButton(label: texts.retry, onTap: onRetry),
        ],
      ),
    );
  }
}
