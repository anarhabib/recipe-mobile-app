import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_text_link.dart';

/// The end of the form: what is missing, the save button, and deleting.
class OwnRecipeEnding extends StatelessWidget {
  const new({
    required this.showsProblem,
    required this.onSave,
    required this.onDelete,
    super.key,
  });

  final bool showsProblem;
  final VoidCallback onSave;

  /// Null for a recipe that isn't saved yet.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final onDelete = this.onDelete;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        if (showsProblem)
          Semantics(
            liveRegion: true,
            child: Text(
              texts.ownRecipeProblem,
              textAlign: .center,
              style: AppTypography.labelStrong.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        WideButton(label: texts.ownMealSave, onTap: onSave),
        if (onDelete != null)
          AccountTextLink(label: texts.ownRecipeDelete, onTap: onDelete),
      ],
    );
  }
}
