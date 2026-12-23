import 'package:flutter/widgets.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_row.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// The row of world kitchens under the categories, and in search.
class KitchenChipRow extends StatelessWidget {
  const new({
    required this.kitchens,
    required this.selectedId,
    required this.languageCode,
    required this.onSelected,
    super.key,
  });

  final List<Kitchen> kitchens;

  /// Null when no kitchen is picked.
  final String? selectedId;
  final String languageCode;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceRow(
      label: AppLocalizations.of(context).discoverWorldKitchens,
      children: [
        for (final kitchen in kitchens)
          SmallChoicePill(
            name: kitchen.shortName.resolve(languageCode),
            isSelected: kitchen.id == selectedId,
            onTap: () => onSelected(kitchen.id),
          ),
      ],
    );
  }
}
