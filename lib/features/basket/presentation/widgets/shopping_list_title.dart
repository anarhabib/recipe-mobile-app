import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/keep_at_home_button.dart';

/// The list's title. Next to it is a hint to tick what was bought, which
/// turns into an offer to keep the bought things in the pantry.
///
/// Both are as tall as a button, so the rows below don't move.
class ShoppingListTitle extends StatelessWidget {
  const new({
    required this.newCount,
    required this.onKeep,
    this.hasHint = true,
    super.key,
  });

  /// How many bought things the pantry doesn't know yet.
  final int newCount;

  /// False while there is nothing to tick.
  final bool hasHint;
  final VoidCallback onKeep;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Wrap(
      alignment: .spaceBetween,
      crossAxisAlignment: .center,
      spacing: AppSpacing.gap8,
      children: [
        Semantics(
          header: true,
          child: Text(texts.basketToBuy, style: AppTypography.titleSmall),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: BlurSwap(
            alignment: .centerRight,
            child: newCount > 0
                ? KeepAtHomeButton(
                    key: const ValueKey('keep'),
                    text: texts.basketKeepAtHome(newCount),
                    count: newCount,
                    onTap: onKeep,
                  )
                : Text(
                    hasHint ? texts.basketBoughtHint : '',
                    key: ValueKey(hasHint ? 'hint' : 'none'),
                    // Ink, not muted, for contrast on the gradient.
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
