import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_text_link.dart';

/// The end of the form: what is missing, the save button, and deleting.
class OwnRecipeEnding extends StatelessWidget {
  const new({
    required this.problem,
    required this.onSave,
    required this.onDelete,
    super.key,
  });

  /// What must be added before it can be saved, or null.
  final String? problem;
  final VoidCallback onSave;

  /// Null for a recipe that isn't saved yet.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final problem = this.problem;
    final onDelete = this.onDelete;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        if (problem != null)
          Semantics(
            liveRegion: true,
            child: Text(
              problem,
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
