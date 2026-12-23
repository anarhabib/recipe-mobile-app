import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/keep_at_home_button.dart';
import 'package:nush/core/widgets/section_title.dart';

/// The Ingredients title. Next to it is a hint to tick what is at home,
/// which turns into an offer to keep the new ticks in the pantry.
///
/// Both are as tall as a button, so the rows below don't move.
class IngredientsTitle extends StatelessWidget {
  const new({required this.newCount, required this.onKeep, super.key});

  /// How many ticked ingredients the pantry doesn't know yet.
  final int newCount;
  final VoidCallback onKeep;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Wrap(
      alignment: .spaceBetween,
      crossAxisAlignment: .center,
      spacing: AppSpacing.gap8,
      children: [
        SectionTitle(texts.recipeIngredients),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: BlurSwap(
            alignment: .centerRight,
            child: newCount > 0
                ? KeepAtHomeButton(
                    key: const ValueKey('keep'),
                    text: texts.recipeKeepAtHome(newCount),
                    count: newCount,
                    onTap: onKeep,
                  )
                : Text(
                    texts.recipeIngredientsHint,
                    key: const ValueKey('hint'),
                    // Ink, not muted, for contrast on the sheet.
                    style: AppTypography.captionSmall.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
