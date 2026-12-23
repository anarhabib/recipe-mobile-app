import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/amount_stepper.dart';

/// − servings + next to the recipe's title.
class ServingsStepper extends StatelessWidget {
  const new({
    required this.servings,
    required this.rose,
    required this.canAdd,
    required this.canRemove,
    required this.onAdd,
    required this.onRemove,
    super.key,
  });

  final int servings;

  /// Whether the last change went up.
  final bool rose;
  final bool canAdd;
  final bool canRemove;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return AmountStepper(
      amount: '$servings',
      unit: texts.recipeServingsUnit(servings),
      rose: rose,
      lessLabel: texts.recipeServingsLess,
      moreLabel: texts.recipeServingsMore,
      onLess: canRemove ? onRemove : null,
      onMore: canAdd ? onAdd : null,
    );
  }
}
