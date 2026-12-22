import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/ink_pill_button.dart';

/// In place of the deck when the pantry is empty or not enough for any
/// recipe, with a button that opens the pantry.
class PantryDeckEmpty extends StatelessWidget {
  const new({
    required this.hasPantry,
    required this.hasAlmostReady,
    required this.onChoose,
    super.key,
  });

  /// Whether the user has picked any ingredients yet.
  final bool hasPantry;

  /// Whether See all has recipes that miss one or two ingredients.
  final bool hasAlmostReady;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final note = switch ((hasPantry, hasAlmostReady)) {
      (false, _) => texts.pantryNotPicked,
      (true, true) => texts.pantryNoneReady,
      (true, false) => texts.pantryNoMatch,
    };

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap18,
      children: [
        Text(note, style: AppTypography.body),
        InkPillButton(label: texts.pantryChoose, onTap: onChoose),
      ],
    );
  }
}
