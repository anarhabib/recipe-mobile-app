import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/ink_pill_button.dart';

/// In place of the deck when the pantry is empty or no recipe is close
/// enough, with a button that opens the pantry.
class PantryDeckEmpty extends StatelessWidget {
  const new({required this.hasPantry, required this.onChoose, super.key});

  /// Whether the user has picked any ingredients yet.
  final bool hasPantry;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap18,
      children: [
        Text(
          hasPantry ? texts.pantryNoMatch : texts.pantryNotPicked,
          style: AppTypography.body,
        ),
        InkPillButton(label: texts.pantryChoose, onTap: onChoose),
      ],
    );
  }
}
